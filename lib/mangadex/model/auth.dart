part of 'model.dart';

extension TokenHelper on TokenResponse {
  bool get isValid => accessToken != null && refreshToken != null;
}

class MangaDexTokenStorage implements TokenStorage<OIDAuthToken> {
  @override
  Future<void> delete() async {
    final storage = Hive.box(gagakuLocalBox);
    await storage.delete('mangadex_tokens');
  }

  @override
  Future<OIDAuthToken?> read() async {
    final storage = Hive.box(gagakuLocalBox);

    final tokenstr = storage.get('mangadex_tokens');
    final token = tokenstr != null
        ? MangaDexTokens.fromJson(json.decode(tokenstr))
        : null;

    if (token != null && token.accessToken != null) {
      return OIDAuthToken(
        accessToken: token.accessToken!,
        refreshToken: token.refreshToken,
        idToken: token.idToken,
      );
    }

    return null;
  }

  @override
  Future<void> write(OIDAuthToken token) async {
    final storage = Hive.box(gagakuLocalBox);

    final mtoken = MangaDexTokens.fromOIDAuthToken(token);
    await storage.put('mangadex_tokens', json.encode(mtoken.toJson()));
  }
}

@Riverpod(keepAlive: true)
MangaDexAuth mangadexAuth(Ref ref) => MangaDexAuth();

/// The MangaDex login session: OIDC login and logout, token refresh, and the
/// stored client credentials and tokens.
///
/// It owns the [Dio] client for the MangaDex API, because the token refresh
/// interceptor has to sit on that client and retry requests through it.
class MangaDexAuth {
  MangaDexAuth({TokenStorage<OIDAuthToken>? tokenStorage}) {
    client =
        Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 5),
              receiveTimeout: const Duration(seconds: 5),
              validateStatus: (status) => true,
            ),
          )
          ..httpClientAdapter = NativeAdapter(
            createCronetEngine: () => createCronetEngine(getUserAgent(true)),
          )
          ..interceptors.add(RateLimitingInterceptor());

    _fresh = Fresh.oAuth2<OIDAuthToken>(
      httpClient: client.clone(),
      tokenStorage: tokenStorage ?? MangaDexTokenStorage(),
      refreshToken: (token, httpClient) => _refreshToken(token),
      shouldRefreshBeforeRequest: (requestOptions, token) {
        if (token == null) {
          return false;
        }

        final expiresAt = token.expiresAt;
        if (expiresAt == null) {
          // Freshly read tokens needs to be refreshed
          return true;
        }

        return expiresAt.difference(DateTime.now()).inSeconds < 30;
      },
    );

    client.interceptors.add(_fresh);
  }

  /// The MangaDex API client, with rate limiting and token refresh.
  late final Dio client;

  late final Fresh<OIDAuthToken> _fresh;

  /// The OIDC credential of the current session, once it has logged in or
  /// refreshed its token.
  Credential? _credential;

  Stream<AuthenticationStatus> get status => _fresh.authenticationStatus;

  /// Whether a token is stored. Waits for the stored token to load.
  Future<bool> loggedIn() async => await _fresh.token != null;

  /// Builds a credential for [token] from the stored client credentials.
  Future<Credential> _credentialFor(OIDAuthToken token) async {
    final stored = Hive.box(gagakuLocalBox).get('mangadex_credentials');
    if (stored == null) {
      // Nothing to refresh or log out with.
      throw RevokeTokenException();
    }

    final creds = MangaDexCredentials.fromJson(json.decode(stored));
    final issuer = await Issuer.discover(MangaDexEndpoints.provider);
    final client = Client(
      issuer,
      creds.clientId,
      clientSecret: creds.clientSecret,
    );

    return client.createCredential(
      accessToken: null, // force use refresh to get new token
      tokenType: token.tokenType,
      refreshToken: token.refreshToken,
      idToken: token.idToken,
    );
  }

  Future<OIDAuthToken> _refreshToken(OIDAuthToken? token) async {
    if (token != null) {
      // Outside the try: a failed issuer lookup (offline) must not revoke the
      // token.
      final credential = _credential ?? await _credentialFor(token);
      try {
        credential.validateToken(validateClaims: true, validateExpiry: true);
        final tokenresp = await credential.getTokenResponse();
        if (tokenresp.isValid) {
          _credential = credential;
          logger.i("refreshToken(): MangaDex token refreshed");
          return OIDAuthToken.fromTokenResponse(tokenresp);
        }

        logger.w(
          "refreshToken() returned error ${tokenresp['error']}",
          error: tokenresp.toString(),
        );
      } catch (e) {
        logger.w("refreshToken() error ${e.toString()}", error: e);
      }
    }

    throw RevokeTokenException();
  }

  Future<bool> authenticate(
    String user,
    String pass,
    String clientId,
    String clientSecret,
  ) async {
    final issuer = await Issuer.discover(MangaDexEndpoints.provider);

    final client = Client(issuer, clientId, clientSecret: clientSecret);

    final flow = Flow.password(client);

    final credential = await flow.loginWithPassword(
      username: user,
      password: pass,
    );

    final token = await credential.getTokenResponse();

    if (token.isValid) {
      await _saveCredentials(user, clientId, clientSecret);
      await _fresh.setToken(OIDAuthToken.fromTokenResponse(token));
      _credential = credential;

      logger.i("authenticate(): MangaDex user logged in");
      return true;
    }

    logger.w(
      "authenticate() returned error ${token['error']}",
      error: token.toString(),
    );

    throw Exception(token['error']);
  }

  Future<void> _saveCredentials(
    String username,
    String clientId,
    String clientSecret,
  ) async {
    final storage = Hive.box(gagakuLocalBox);

    final creds = MangaDexCredentials(
      username: username,
      clientId: clientId,
      clientSecret: clientSecret,
    );

    await storage.put('mangadex_credentials', json.encode(creds.toJson()));
  }

  /// Ends the session on the server, then clears the stored token.
  ///
  /// The local token is cleared even if the server request fails, so that
  /// logging out always works offline.
  Future<void> logout() async {
    final token = await _fresh.token;
    if (token == null) {
      return;
    }

    try {
      final credential = _credential ?? await _credentialFor(token);
      final logoutUrl = credential.generateLogoutUrl();
      if (logoutUrl != null) {
        final response = await http.post(logoutUrl);

        if (response.statusCode != 200) {
          logger.w(
            "logout() returned code ${response.statusCode}",
            error: response.body,
          );
        }
      }
    } catch (e) {
      logger.w("logout() error ${e.toString()}", error: e);
    }

    _credential = null;
    await _fresh.clearToken();
    logger.i("logout(): MangaDex user logged out");
  }
}

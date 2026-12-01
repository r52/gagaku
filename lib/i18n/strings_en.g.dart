///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$navigation$en navigation = Translations$navigation$en.internal(_root);
	late final Translations$about$en about = Translations$about$en.internal(_root);
	late final Translations$ui$en ui = Translations$ui$en.internal(_root);
	late final Translations$errors$en errors = Translations$errors$en.internal(_root);
	late final Translations$auth$en auth = Translations$auth$en.internal(_root);

	/// en: 'Library'
	String get library => 'Library';

	late final Translations$history$en history = Translations$history$en.internal(_root);
	late final Translations$localLibrary$en localLibrary = Translations$localLibrary$en.internal(_root);
	late final Translations$webSources$en webSources = Translations$webSources$en.internal(_root);
	late final Translations$search$en search = Translations$search$en.internal(_root);

	/// en: 'Settings'
	String get settings => 'Settings';

	/// en: '$arg Settings'
	String arg_settings({required Object arg}) => '${arg} ${_root.settings}';

	/// en: 'Save Settings'
	String get saveSettings => 'Save Settings';

	/// en: '(one) {$n Manga} (other) {$n Manga}'
	String num_manga({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} Manga',
		other: '${n} Manga',
	);

	/// en: 'Titles'
	String get titles => 'Titles';

	/// en: '(one) {$n Title} (other) {$n Titles}'
	String num_titles({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} Title',
		other: '${n} Titles',
	);

	/// en: 'Feed'
	String get feed => 'Feed';

	/// en: '(one) {$n item} (other) {$n items}'
	String num_items({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} item',
		other: '${n} items',
	);

	late final Translations$theme$en theme = Translations$theme$en.internal(_root);
	late final Translations$startup$en startup = Translations$startup$en.internal(_root);
	late final Translations$reader$en reader = Translations$reader$en.internal(_root);
	late final Translations$mangadex$en mangadex = Translations$mangadex$en.internal(_root);
	late final Translations$mangaView$en mangaView = Translations$mangaView$en.internal(_root);
	late final Translations$readingStatus$en readingStatus = Translations$readingStatus$en.internal(_root);
	late final Translations$mangaStatus$en mangaStatus = Translations$mangaStatus$en.internal(_root);
	late final Translations$mangaActions$en mangaActions = Translations$mangaActions$en.internal(_root);
	late final Translations$mangaRelations$en mangaRelations = Translations$mangaRelations$en.internal(_root);
	late final Translations$tracking$en tracking = Translations$tracking$en.internal(_root);
	late final Translations$contentRating$en contentRating = Translations$contentRating$en.internal(_root);
	late final Translations$language$en language = Translations$language$en.internal(_root);
	late final Translations$colors$en colors = Translations$colors$en.internal(_root);
	late final Translations$cache$en cache = Translations$cache$en.internal(_root);
	late final Translations$backup$en backup = Translations$backup$en.internal(_root);
	late final Translations$sync$en sync = Translations$sync$en.internal(_root);
	late final Translations$chapterFeed$en chapterFeed = Translations$chapterFeed$en.internal(_root);
	late final Translations$updates$en updates = Translations$updates$en.internal(_root);
}

// Path: navigation
class Translations$navigation$en {
	Translations$navigation$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Read'
	String get read => 'Read';

	/// en: 'Expand navigation'
	String get expand => 'Expand navigation';

	/// en: 'Collapse navigation'
	String get collapse => 'Collapse navigation';

	/// en: 'Open navigation'
	String get openMenu => 'Open navigation';

	/// en: 'Open navigation: update available'
	String get menuUpdateAvailable => 'Open navigation: update available';

	/// en: 'Settings'
	String get globalSettings => 'Settings';

	/// en: 'MangaDex'
	String get mangaDex => 'MangaDex';
}

// Path: about
class Translations$about$en {
	Translations$about$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Flutter: $version'
	String flutter({required Object version}) => 'Flutter: ${version}';

	/// en: 'Dart: $version'
	String dart({required Object version}) => 'Dart: ${version}';

	/// en: 'Built on: $timestamp'
	String builtOn({required Object timestamp}) => 'Built on: ${timestamp}';

	/// en: 'License: MIT'
	String get license => 'License: MIT';

	/// en: 'Source code on GitHub'
	String get sourceCode => 'Source code on GitHub';
}

// Path: ui
class Translations$ui$en {
	Translations$ui$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Add'
	String get add => 'Add';

	/// en: 'Add New'
	String get addNew => 'Add New';

	/// en: 'Page ${current} of ${total}'
	String pageOfTotal({required Object current, required Object total}) => 'Page ${current} of ${total}';

	/// en: 'Go'
	String get go => 'Go';

	/// en: 'Ok'
	String get ok => 'Ok';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Submit'
	String get submit => 'Submit';

	/// en: 'Yes'
	String get yes => 'Yes';

	/// en: 'No'
	String get no => 'No';

	/// en: 'None'
	String get none => 'None';

	/// en: 'Block'
	String get block => 'Block';

	/// en: 'Unblock'
	String get unblock => 'Unblock';

	/// en: 'Follow'
	String get follow => 'Follow';

	/// en: 'Unfollow'
	String get unfollow => 'Unfollow';

	/// en: 'Create'
	String get create => 'Create';

	/// en: 'Edit'
	String get edit => 'Edit';

	/// en: 'Edited'
	String get edited => 'Edited';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Rename'
	String get rename => 'Rename';

	/// en: 'Clear'
	String get clear => 'Clear';

	/// en: 'Grid view'
	String get gridView => 'Grid view';

	/// en: 'List view'
	String get listView => 'List view';

	/// en: 'Detailed view'
	String get detailedView => 'Detailed view';

	/// en: 'Grid Size'
	String get gridSize => 'Grid Size';

	/// en: 'Loading...'
	String get loadingDot => 'Loading...';

	/// en: 'Copied to clipboard!'
	String get copyClipboard => 'Copied to clipboard!';

	/// en: 'Paste from Clipboard'
	String get pasteClipboard => 'Paste from Clipboard';

	/// en: 'Hint: Drag to reorder'
	String get dragHint => 'Hint: Drag to reorder';

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'NOTE: THIS ACTION IS IRREVERSIBLE'
	String get irreversibleWarning => 'NOTE: THIS ACTION IS IRREVERSIBLE';

	/// en: 'Filter Items'
	String get filterItems => 'Filter Items';

	/// en: 'All Locales'
	String get allLocales => 'All Locales';

	/// en: '$count Selected'
	String selected({required Object count}) => '${count} Selected';

	/// en: 'Unknown'
	String get unknown => 'Unknown';

	/// en: 'Are you sure you want to continue?'
	String get sureContinue => 'Are you sure you want to continue?';

	/// en: 'Scroll to top'
	String get scrollToTop => 'Scroll to top';

	/// en: 'Decrease'
	String get decrease => 'Decrease';

	/// en: 'Increase'
	String get increase => 'Increase';
}

// Path: errors
class Translations$errors$en {
	Translations$errors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Error'
	String get generic => 'Error';

	/// en: 'No titles'
	String get notitles => 'No titles';

	/// en: 'No lists'
	String get nolists => 'No lists';

	/// en: 'No repos'
	String get norepos => 'No repos';

	/// en: 'No items'
	String get noitems => 'No items';

	/// en: 'Unsupported URL'
	String get unsupportedUrl => 'Unsupported URL';

	/// en: 'Failed to login: $reason'
	String loginFail({required Object reason}) => 'Failed to login: ${reason}';

	/// en: 'Unsupported extension type'
	String get unsupportedSource => 'Unsupported extension type';

	/// en: 'Something went wrong while fetching a new page'
	String get fetchFail => 'Something went wrong while fetching a new page';

	/// en: 'Page Not Found'
	String get pageNotFound => 'Page Not Found';

	/// en: 'Can't find a page for: $url'
	String pageNotFoundArg({required Object url}) => 'Can\'t find a page for: ${url}';

	/// en: 'Failed to launch $url'
	String failedLaunchUrl({required Object url}) => 'Failed to launch ${url}';

	/// en: 'This folder is not on device storage. Choose a folder on internal storage or an SD card.'
	String get directoryPathUnavailable => 'This folder is not on device storage. Choose a folder on internal storage or an SD card.';
}

// Path: auth
class Translations$auth$en {
	Translations$auth$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Login'
	String get login => 'Login';

	/// en: 'Logout'
	String get logout => 'Logout';

	/// en: 'Username'
	String get username => 'Username';

	/// en: 'Password'
	String get password => 'Password';

	/// en: 'Username cannot be empty'
	String get usernameEmptyWarning => 'Username cannot be empty';

	/// en: 'Password cannot be empty'
	String get passwordEmptyWarning => 'Password cannot be empty';

	/// en: 'Client ID'
	String get clientId => 'Client ID';

	/// en: 'Client Secret'
	String get clientSecret => 'Client Secret';

	/// en: 'Client ID cannot be empty'
	String get clientIdEmptyWarning => 'Client ID cannot be empty';

	/// en: 'Client Secret cannot be empty'
	String get clientSecretEmptyWarning => 'Client Secret cannot be empty';

	/// en: 'Username/Password/Client ID/Client Secret cannot be empty'
	String get fieldsEmptyWarning => 'Username/Password/Client ID/Client Secret cannot be empty';

	/// en: 'Logged in as: $user'
	String loggedInAs({required Object user}) => 'Logged in as: ${user}';

	/// en: 'Authenticating...'
	String get authenticating => 'Authenticating...';

	/// en: 'Login Successful'
	String get loginSuccess => 'Login Successful';

	/// en: 'Login Failed: $error'
	String loginFailed({required Object error}) => 'Login Failed: ${error}';

	/// en: 'Logging in...'
	String get loggingIn => 'Logging in...';

	/// en: 'The sign-in response did not include an access token.'
	String get missingAccessToken => 'The sign-in response did not include an access token.';
}

// Path: history
class Translations$history$en {
	Translations$history$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'History'
	String get text => 'History';

	/// en: 'Clear History'
	String get clear => 'Clear History';

	/// en: 'Are you sure you want to remove all history?'
	String get clearWarning => 'Are you sure you want to remove all history?';
}

// Path: localLibrary
class Translations$localLibrary$en {
	Translations$localLibrary$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Local Library'
	String get text => 'Local Library';

	/// en: 'Extracting archive...'
	String get extractingArchive => 'Extracting archive...';

	/// en: 'Loading directory...'
	String get loadingDir => 'Loading directory...';

	/// en: 'This archive contains no readable images!'
	String get archiveUnreadableWarning => 'This archive contains no readable images!';

	/// en: 'This directory contains no readable images!'
	String get dirUnreadableWarning => 'This directory contains no readable images!';

	late final Translations$localLibrary$settings$en settings = Translations$localLibrary$settings$en.internal(_root);

	/// en: 'Read Archive'
	String get readArchive => 'Read Archive';

	/// en: 'Read Document'
	String get readDocument => 'Read Document';

	/// en: 'This document could not be opened.'
	String get documentOpenFailed => 'This document could not be opened.';

	/// en: 'External document links are disabled.'
	String get documentExternalLinkBlocked => 'External document links are disabled.';

	/// en: 'Previous page or section'
	String get documentPrevious => 'Previous page or section';

	/// en: 'Next page or section'
	String get documentNext => 'Next page or section';

	/// en: 'Previous chapter'
	String get documentPreviousChapter => 'Previous chapter';

	/// en: 'Next chapter'
	String get documentNextChapter => 'Next chapter';

	/// en: 'Table of contents'
	String get documentContents => 'Table of contents';

	/// en: 'Jump to page'
	String get documentJumpPage => 'Jump to page';

	/// en: 'Page $current of $total'
	String documentPage({required Object current, required Object total}) => 'Page ${current} of ${total}';

	/// en: 'Chapter $number'
	String documentChapter({required Object number}) => 'Chapter ${number}';

	/// en: 'Jump within current section'
	String get documentJumpSection => 'Jump within current section';

	/// en: 'Position in current section: $percent%'
	String documentSectionProgress({required Object percent}) => 'Position in current section: ${percent}%';

	/// en: 'Decrease text size'
	String get documentDecreaseText => 'Decrease text size';

	/// en: 'Increase text size'
	String get documentIncreaseText => 'Increase text size';

	/// en: 'Reset text size'
	String get documentResetText => 'Reset text size';

	/// en: 'Use continuous scrolling'
	String get documentScrollMode => 'Use continuous scrolling';

	/// en: 'Use paginated mode'
	String get documentPaginatedMode => 'Use paginated mode';

	/// en: 'No library directory set!'
	String get noPathWarning => 'No library directory set!';

	/// en: 'Set Library Directory'
	String get setPath => 'Set Library Directory';

	/// en: 'Scanning library...'
	String get scanning => 'Scanning library...';

	late final Translations$localLibrary$errors$en errors = Translations$localLibrary$errors$en.internal(_root);
	late final Translations$localLibrary$sort$en sort = Translations$localLibrary$sort$en.internal(_root);
}

// Path: webSources
class Translations$webSources$en {
	Translations$webSources$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Web Sources'
	String get text => 'Web Sources';

	/// en: 'Home'
	String get home => 'Home';

	/// en: 'Homepages'
	String get homepages => 'Homepages';

	/// en: 'Open URL'
	String get openUrl => 'Open URL';

	/// en: 'Open Link'
	String get openLink => 'Open Link';

	late final Translations$webSources$supportedUrl$en supportedUrl = Translations$webSources$supportedUrl$en.internal(_root);
	late final Translations$webSources$settings$en settings = Translations$webSources$settings$en.internal(_root);
	late final Translations$webSources$repo$en repo = Translations$webSources$repo$en.internal(_root);
	late final Translations$webSources$source$en source = Translations$webSources$source$en.internal(_root);

	/// en: 'No extensions installed!'
	String get noSourcesWarning => 'No extensions installed!';

	/// en: 'No searchable extensions installed!'
	String get noSearchableSourcesWarning => 'No searchable extensions installed!';

	/// en: 'Extension Search'
	String get sourceSearch => 'Extension Search';

	/// en: 'Reset Read Markers'
	String get resetRead => 'Reset Read Markers';

	/// en: 'Are you sure you want to reset all read markers for this manga?'
	String get resetReadWarning => 'Are you sure you want to reset all read markers for this manga?';

	/// en: 'Reset all Read Markers'
	String get resetAllRead => 'Reset all Read Markers';

	/// en: 'Are you sure you want to reset all read markers?'
	String get resetAllReadWarning => 'Are you sure you want to reset all read markers?';

	/// en: 'Favorites'
	String get favorites => 'Favorites';

	/// en: 'Error loading installed sources'
	String get loadInstalledSourcesError => 'Error loading installed sources';

	/// en: 'Search with extensions'
	String get searchWithExt => 'Search with extensions';

	/// en: 'Your manga browsing history appears here'
	String get historyHere => 'Your manga browsing history appears here';

	/// en: 'Save History?'
	String get saveHistory => 'Save History?';

	/// en: 'This extension requires CF bypass. It may not work correctly Try connecting to this page from a browser before installing this extension'
	String get cfRequired => 'This extension requires CF bypass. It may not work correctly\nTry connecting to this page from a browser before installing this extension';

	late final Translations$webSources$trackers$en trackers = Translations$webSources$trackers$en.internal(_root);
}

// Path: search
class Translations$search$en {
	Translations$search$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Search'
	String get text => 'Search';

	/// en: 'Search $arg'
	String arg({required Object arg}) => 'Search ${arg}';

	/// en: 'Search Filters'
	String get filters => 'Search Filters';

	/// en: 'Reset Filters'
	String get resetFilters => 'Reset Filters';

	/// en: 'Apply Filters'
	String get applyFilters => 'Apply Filters';

	/// en: 'Filter tags'
	String get filterTags => 'Filter tags';

	/// en: 'Other Options'
	String get otherOptions => 'Other Options';

	/// en: 'Inclusion Mode'
	String get inclusion => 'Inclusion Mode';

	/// en: 'Exclusion Mode'
	String get exclusion => 'Exclusion Mode';

	/// en: 'Any'
	String get any => 'Any';

	/// en: 'Advanced Search...'
	String get advancedSearch => 'Advanced Search...';

	/// en: 'Advanced search for '$arg'...'
	String advanced_for({required Object arg}) => 'Advanced search for \'${arg}\'...';
}

// Path: theme
class Translations$theme$en {
	Translations$theme$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Theme Mode'
	String get mode => 'Theme Mode';

	/// en: 'Theme Color'
	String get color => 'Theme Color';

	/// en: 'Light'
	String get light => 'Light';

	/// en: 'Dark'
	String get dark => 'Dark';

	/// en: 'System Defined'
	String get system => 'System Defined';
}

// Path: startup
class Translations$startup$en {
	Translations$startup$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Startup Section'
	String get section => 'Startup Section';

	/// en: 'Choose which section opens when Gagaku starts normally'
	String get sectionSub => 'Choose which section opens when Gagaku starts normally';

	/// en: 'MangaDex'
	String get mangadex => 'MangaDex';

	/// en: 'Web Sources'
	String get webSources => _root.webSources.text;

	/// en: 'Local Library'
	String get localLibrary => _root.localLibrary.text;
}

// Path: reader
class Translations$reader$en {
	Translations$reader$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$reader$direction$en direction = Translations$reader$direction$en.internal(_root);
	late final Translations$reader$format$en format = Translations$reader$format$en.internal(_root);

	/// en: 'Reader Settings'
	String get settings => 'Reader Settings';

	/// en: 'Toggle Page Size'
	String get togglePageSize => 'Toggle Page Size';

	/// en: 'Progress Bar'
	String get progressBar => 'Progress Bar';

	/// en: 'Swipe Gestures'
	String get swipeGestures => 'Swipe Gestures';

	/// en: 'Click/Tap to Turn Page'
	String get clickToTurn => 'Click/Tap to Turn Page';

	/// en: 'Page Preload'
	String get precacheCount => 'Page Preload';

	/// en: 'Max (not recommended)'
	String get precacheMax => 'Max (not recommended)';

	/// en: 'Read on external site:'
	String get readExternal => 'Read on external site:';

	/// en: 'Go to page'
	String get gotoPage => 'Go to page';

	/// en: 'Page ${current} of ${total}'
	String pageCount({required Object current, required Object total}) => 'Page ${current} of ${total}';
}

// Path: mangadex
class Translations$mangadex$en {
	Translations$mangadex$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Home'
	String get home => 'Home';

	/// en: 'My Feed'
	String get myFeed => 'My Feed';

	/// en: 'My Lists'
	String get myLists => 'My Lists';

	/// en: 'Followed Lists'
	String get followedLists => 'Followed Lists';

	/// en: 'Popular New Titles'
	String get popularNewTitles => 'Popular New Titles';

	/// en: 'Staff Picks'
	String get staffPicks => 'Staff Picks';

	/// en: 'Seasonal'
	String get seasonal => 'Seasonal';

	/// en: 'Recently Added'
	String get recentlyAdded => 'Recently Added';

	/// en: 'By Chapter'
	String get byChapter => 'By Chapter';

	/// en: 'By Manga'
	String get byManga => 'By Manga';

	/// en: 'Reading History (local)'
	String get localHistory => 'Reading History (local)';

	/// en: 'Create New List'
	String get createNewList => 'Create New List';

	/// en: '+ Create New List'
	String get createNewListBtn => '+ ${_root.mangadex.createNewList}';

	/// en: 'List Name'
	String get listName => 'List Name';

	/// en: 'List Feed'
	String get listFeed => 'List Feed';

	/// en: 'List name cannot be empty'
	String get listNameEmptyWarning => 'List name cannot be empty';

	/// en: 'List with ID $id does not exist!'
	String listNotExistError({required Object id}) => 'List with ID ${id} does not exist!';

	/// en: 'Edit List'
	String get editList => '${_root.ui.edit} List';

	/// en: 'Failed to edit list: $error'
	String editListError({required Object error}) => 'Failed to edit list: ${error}';

	/// en: 'Create List'
	String get createList => '${_root.ui.create} List';

	/// en: 'Delete List'
	String get deleteList => '${_root.ui.delete} List';

	/// en: 'List deleted'
	String get deleteListOk => 'List deleted';

	/// en: 'Failed to delete list: $error'
	String deleteListError({required Object error}) => 'Failed to delete list: ${error}';

	/// en: 'Are you sure you want to permanently delete '$list'?'
	String deleteListWarning({required Object list}) => 'Are you sure you want to permanently delete \'${list}\'?';

	/// en: 'Private list'
	String get privateList => 'Private list';

	/// en: 'New List'
	String get newList => 'New List';

	/// en: 'New list created'
	String get newListOk => 'New list created';

	/// en: 'Failed to create list: $error'
	String newListError({required Object error}) => 'Failed to create list: ${error}';

	/// en: 'Official Publisher'
	String get officialPub => 'Official Publisher';

	/// en: 'Group Description'
	String get groupDesc => 'Group Description';

	/// en: 'Group Titles'
	String get groupTitles => 'Group Titles';

	/// en: 'Login to MangaDex'
	String get login => 'Login to MangaDex';

	/// en: 'Content Rating'
	String get contentRating => 'Content Rating';

	/// en: 'Demographic'
	String get demographic => 'Demographic';

	/// en: 'Publication Status'
	String get pubStatus => 'Publication Status';

	/// en: 'Trending this year'
	String get trendingThisYear => 'Trending this year';

	/// en: 'By Popularity'
	String get byPopularity => 'By Popularity';

	/// en: 'Browse all $tag titles'
	String tagTitles({required Object tag}) => 'Browse all ${tag} titles';

	late final Translations$mangadex$creator$en creator = Translations$mangadex$creator$en.internal(_root);

	/// en: 'Visibility'
	String get visibility => 'Visibility';

	late final Translations$mangadex$listVisibility$en listVisibility = Translations$mangadex$listVisibility$en.internal(_root);

	/// en: 'Add Titles'
	String get addTitles => '${_root.ui.add} ${_root.titles}';

	late final Translations$mangadex$settings$en settings = Translations$mangadex$settings$en.internal(_root);
	late final Translations$mangadex$sort$en sort = Translations$mangadex$sort$en.internal(_root);
	List<String> get ratings => [
		'Remove Rating',
		'(1) Appalling',
		'(2) Horrible',
		'(3) Very Bad',
		'(4) Bad',
		'(5) Average',
		'(6) Fine',
		'(7) Good',
		'(8) Very Good',
		'(9) Great',
		'(10) Masterpiece',
	];
}

// Path: mangaView
class Translations$mangaView$en {
	Translations$mangaView$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Alt. Titles'
	String get altTitles => 'Alt. Titles';

	/// en: 'Synopsis'
	String get synopsis => 'Synopsis';

	/// en: 'Info'
	String get info => 'Info';

	/// en: 'Author'
	String get author => 'Author';

	/// en: 'Artist'
	String get artist => 'Artist';

	/// en: 'Demographics'
	String get demographic => 'Demographics';

	/// en: 'Genres'
	String get genre => 'Genres';

	/// en: 'Themes'
	String get theme => 'Themes';

	/// en: 'Format'
	String get format => 'Format';

	/// en: 'Track'
	String get track => 'Track';

	/// en: 'Open on $arg'
	String openOn({required Object arg}) => 'Open on ${arg}';

	/// en: 'Chapters'
	String get chapters => 'Chapters';

	/// en: 'Art'
	String get art => 'Art';

	/// en: 'Related'
	String get related => 'Related';

	/// en: 'Related Titles'
	String get relatedTitles => 'Related Titles';

	/// en: 'Volume $n'
	String volume({required Object n}) => 'Volume ${n}';

	/// en: 'No Volume'
	String get noVolume => 'No Volume';

	/// en: 'Chapter $n'
	String chapter({required Object n}) => 'Chapter ${n}';

	/// en: 'Official Raw'
	String get officialRaw => 'Official Raw';

	/// en: 'Final Volume/Chapter'
	String get finalChapter => 'Final Volume/Chapter';

	/// en: 'Mark all visible as $arg'
	String markAllVisibleAs({required Object arg}) => 'Mark all visible as ${arg}';

	/// en: 'Mark all as $arg'
	String markAllAs({required Object arg}) => 'Mark all as ${arg}';

	/// en: 'read'
	String get read => 'read';

	/// en: 'unread'
	String get unread => 'unread';

	/// en: 'Are you sure you want to mark all visible chapters as ${arg}?'
	String markAllWarning({required Object arg}) => 'Are you sure you want to mark all visible chapters as ${arg}?';

	/// en: 'Mark as $arg'
	String markAs({required Object arg}) => 'Mark as ${arg}';

	/// en: 'Copy gagaku link'
	String get copyLink => 'Copy gagaku link';
}

// Path: readingStatus
class Translations$readingStatus$en {
	Translations$readingStatus$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Remove'
	String get remove => 'Remove';

	/// en: 'Reading'
	String get reading => 'Reading';

	/// en: 'On Hold'
	String get on_hold => 'On Hold';

	/// en: 'Plan to Read'
	String get plan_to_read => 'Plan to Read';

	/// en: 'Dropped'
	String get dropped => 'Dropped';

	/// en: 'Re-reading'
	String get re_reading => 'Re-reading';

	/// en: 'Completed'
	String get completed => 'Completed';
}

// Path: mangaStatus
class Translations$mangaStatus$en {
	Translations$mangaStatus$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Completed'
	String get completed => 'Completed';

	/// en: 'Ongoing'
	String get ongoing => 'Ongoing';

	/// en: 'Cancelled'
	String get cancelled => 'Cancelled';

	/// en: 'Hiatus'
	String get hiatus => 'Hiatus';
}

// Path: mangaActions
class Translations$mangaActions$en {
	Translations$mangaActions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Add to Library'
	String get addToLibrary => 'Add to Library';

	/// en: 'Follow Manga'
	String get follow => 'Follow Manga';

	/// en: 'Unfollow Manga'
	String get unfollow => 'Unfollow Manga';

	/// en: 'Add to Favorites'
	String get favorite => 'Add to Favorites';

	/// en: 'Remove from History'
	String get removeHistory => 'Remove from History';
}

// Path: mangaRelations
class Translations$mangaRelations$en {
	Translations$mangaRelations$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Monochrome'
	String get monochrome => 'Monochrome';

	/// en: 'Main Story'
	String get main_story => 'Main Story';

	/// en: 'Adapted from'
	String get adapted_from => 'Adapted from';

	/// en: 'Based on'
	String get based_on => 'Based on';

	/// en: 'Prequel'
	String get prequel => 'Prequel';

	/// en: 'Side story'
	String get side_story => 'Side story';

	/// en: 'Doujinshi'
	String get doujinshi => 'Doujinshi';

	/// en: 'Same franchise'
	String get same_franchise => 'Same franchise';

	/// en: 'Shared universe'
	String get shared_universe => 'Shared universe';

	/// en: 'Sequel'
	String get sequel => 'Sequel';

	/// en: 'Spinoff'
	String get spin_off => 'Spinoff';

	/// en: 'Alternate story'
	String get alternate_story => 'Alternate story';

	/// en: 'Alternate version'
	String get alternate_version => 'Alternate version';

	/// en: 'Pre-serialization'
	String get preserialization => 'Pre-serialization';

	/// en: 'Colored'
	String get colored => 'Colored';

	/// en: 'Serialization'
	String get serialization => 'Serialization';
}

// Path: tracking
class Translations$tracking$en {
	Translations$tracking$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Links'
	String get links => 'Links';

	/// en: 'Discord'
	String get discord => 'Discord';

	/// en: 'Website'
	String get website => 'Website';

	/// en: 'Twitter'
	String get twitter => 'Twitter';

	/// en: 'Pixiv'
	String get pixiv => 'Pixiv';

	/// en: 'YouTube'
	String get youtube => 'YouTube';

	/// en: 'Nothing here!'
	String get nothing => 'Nothing here!';
}

// Path: contentRating
class Translations$contentRating$en {
	Translations$contentRating$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Safe'
	String get safe => 'Safe';

	/// en: 'Suggestive'
	String get suggestive => 'Suggestive';

	/// en: 'Erotica'
	String get erotica => 'Erotica';

	/// en: 'Pornographic'
	String get pornographic => 'Pornographic';
}

// Path: language
class Translations$language$en {
	Translations$language$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'English'
	String get en => 'English';

	/// en: 'Arabic'
	String get ar => 'Arabic';

	/// en: 'Azerbaijani'
	String get az => 'Azerbaijani';

	/// en: 'Bengali'
	String get bn => 'Bengali';

	/// en: 'Bulgarian'
	String get bg => 'Bulgarian';

	/// en: 'Burmese'
	String get my => 'Burmese';

	/// en: 'Catalan'
	String get ca => 'Catalan';

	/// en: 'Chinese (Simp.)'
	String get zh => 'Chinese (Simp.)';

	/// en: 'Chinese (Trad.)'
	String get zh_hk => 'Chinese (Trad.)';

	/// en: 'Croatian'
	String get hr => 'Croatian';

	/// en: 'Czech'
	String get cs => 'Czech';

	/// en: 'Danish'
	String get da => 'Danish';

	/// en: 'Dutch'
	String get nl => 'Dutch';

	/// en: 'Esperanto'
	String get eo => 'Esperanto';

	/// en: 'Estonian'
	String get et => 'Estonian';

	/// en: 'Filipino'
	String get tl => 'Filipino';

	/// en: 'Finnish'
	String get fi => 'Finnish';

	/// en: 'French'
	String get fr => 'French';

	/// en: 'Georgian'
	String get ka => 'Georgian';

	/// en: 'German'
	String get de => 'German';

	/// en: 'Greek'
	String get el => 'Greek';

	/// en: 'Hebrew'
	String get he => 'Hebrew';

	/// en: 'Hindi'
	String get hi => 'Hindi';

	/// en: 'Hungarian'
	String get hu => 'Hungarian';

	/// en: 'Indonesian'
	String get id => 'Indonesian';

	/// en: 'Italian'
	String get it => 'Italian';

	/// en: 'Japanese'
	String get ja => 'Japanese';

	/// en: 'Kazakh'
	String get kk => 'Kazakh';

	/// en: 'Korean'
	String get ko => 'Korean';

	/// en: 'Latin'
	String get la => 'Latin';

	/// en: 'Lithuanian'
	String get lt => 'Lithuanian';

	/// en: 'Malay'
	String get ms => 'Malay';

	/// en: 'Mongolian'
	String get mn => 'Mongolian';

	/// en: 'Nepali'
	String get ne => 'Nepali';

	/// en: 'Norwegian'
	String get no => 'Norwegian';

	/// en: 'Persian'
	String get fa => 'Persian';

	/// en: 'Polish'
	String get pl => 'Polish';

	/// en: 'Portuguese (BR)'
	String get pt_br => 'Portuguese (BR)';

	/// en: 'Portuguese'
	String get pt => 'Portuguese';

	/// en: 'Romanian'
	String get ro => 'Romanian';

	/// en: 'Russian'
	String get ru => 'Russian';

	/// en: 'Serbian'
	String get sr => 'Serbian';

	/// en: 'Slovak'
	String get sk => 'Slovak';

	/// en: 'Spanish'
	String get es => 'Spanish';

	/// en: 'Spanish (LATAM)'
	String get es_la => 'Spanish (LATAM)';

	/// en: 'Swedish'
	String get sv => 'Swedish';

	/// en: 'Tamil'
	String get ta => 'Tamil';

	/// en: 'Thai'
	String get th => 'Thai';

	/// en: 'Turkish'
	String get tr => 'Turkish';

	/// en: 'Ukrainian'
	String get uk => 'Ukrainian';

	/// en: 'Vietnam'
	String get vi => 'Vietnam';

	/// en: 'Japanese (Romanized)'
	String get ja_ro => 'Japanese (Romanized)';

	/// en: 'Korean (Romanized)'
	String get ko_ro => 'Korean (Romanized)';

	/// en: 'Chinese (Romanized)'
	String get zh_ro => 'Chinese (Romanized)';

	/// en: 'Other'
	String get other => 'Other';
}

// Path: colors
class Translations$colors$en {
	Translations$colors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Lime'
	String get lime => 'Lime';

	/// en: 'Grey'
	String get grey => 'Grey';

	/// en: 'Amber'
	String get amber => 'Amber';

	/// en: 'Blue'
	String get blue => 'Blue';

	/// en: 'Teal'
	String get teal => 'Teal';

	/// en: 'Green'
	String get green => 'Green';

	/// en: 'Light Green'
	String get lightgreen => 'Light Green';

	/// en: 'Red'
	String get red => 'Red';

	/// en: 'Orange'
	String get orange => 'Orange';

	/// en: 'Yellow'
	String get yellow => 'Yellow';

	/// en: 'Purple'
	String get purple => 'Purple';
}

// Path: cache
class Translations$cache$en {
	Translations$cache$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Clear Cache'
	String get clear => 'Clear Cache';

	/// en: 'Deletes all cached data. ONLY DO THIS IF YOU KNOW WHAT YOU ARE DOING!'
	String get clearSub => 'Deletes all cached data. ONLY DO THIS IF YOU KNOW WHAT YOU ARE DOING!';

	/// en: 'Are you sure you want to delete all cached data?'
	String get clearWarning => 'Are you sure you want to delete all cached data?';

	/// en: 'Cache cleared'
	String get clearSuccess => 'Cache cleared';
}

// Path: backup
class Translations$backup$en {
	Translations$backup$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Backup Data'
	String get data => 'Backup Data';

	/// en: 'Backup all gagaku data and settings (excludes MangaDex login and local library files)'
	String get dataSub => 'Backup all gagaku data and settings (excludes MangaDex login and local library files)';

	/// en: 'Restore Backup'
	String get restore => 'Restore Backup';

	/// en: 'Restoring data from a backup file will overwrite all existing data. Are you sure you want to continue?'
	String get restoreWarning => 'Restoring data from a backup file will overwrite all existing data. Are you sure you want to continue?';

	/// en: 'Restore Data from File'
	String get fromFile => 'Restore Data from File';

	/// en: 'Backup saved'
	String get success => 'Backup saved';

	/// en: 'Backup restored'
	String get restoreSuccess => 'Backup restored';

	/// en: 'Backup cancelled'
	String get cancelled => 'Backup cancelled';

	/// en: 'Backup restore cancelled'
	String get restoreCancelled => 'Backup restore cancelled';

	/// en: 'Backup restore failed'
	String get restoreFail => 'Backup restore failed';

	/// en: 'Database Directory'
	String get dataLocation => 'Database Directory';

	/// en: 'Moves the live ObjectBox database after restart. This is not safe for concurrent multi-device synchronization; use Database Sync instead.'
	String get dataLocSub => 'Moves the live ObjectBox database after restart. This is not safe for concurrent multi-device synchronization; use Database Sync instead.';

	/// en: 'Default'
	String get dataLocDefault => 'Default';
}

// Path: sync
class Translations$sync$en {
	Translations$sync$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Database Sync'
	String get title => 'Database Sync';

	/// en: 'Automatically synchronizes all ObjectBox data through storage you control. Hive settings, credentials, local-library paths, and caches remain device-local.'
	String get description => 'Automatically synchronizes all ObjectBox data through storage you control. Hive settings, credentials, local-library paths, and caches remain device-local.';

	/// en: 'Disabled'
	String get disabled => 'Disabled';

	/// en: 'Configured'
	String get configured => 'Configured';

	/// en: 'Filesystem directory'
	String get filesystem => 'Filesystem directory';

	/// en: 'Android document tree'
	String get documentTree => 'Android document tree';

	/// en: 'Create Filesystem Profile'
	String get createFilesystem => 'Create Filesystem Profile';

	/// en: 'Choose an empty native filesystem directory and publish this device's data.'
	String get createFilesystemSub => 'Choose an empty native filesystem directory and publish this device\'s data.';

	/// en: 'Join Filesystem Profile'
	String get joinFilesystem => 'Join Filesystem Profile';

	/// en: 'Choose a native filesystem directory containing a Gagaku sync profile.'
	String get joinFilesystemSub => 'Choose a native filesystem directory containing a Gagaku sync profile.';

	/// en: 'Create Document Provider Profile'
	String get createDocumentTree => 'Create Document Provider Profile';

	/// en: 'Choose an empty Android document tree, including a folder provided by Google Drive, and publish this device's data.'
	String get createDocumentTreeSub => 'Choose an empty Android document tree, including a folder provided by Google Drive, and publish this device\'s data.';

	/// en: 'Join Document Provider Profile'
	String get joinDocumentTree => 'Join Document Provider Profile';

	/// en: 'Choose an Android document tree containing a Gagaku sync profile.'
	String get joinDocumentTreeSub => 'Choose an Android document tree containing a Gagaku sync profile.';

	/// en: 'Device Name'
	String get deviceName => 'Device Name';

	/// en: 'Gagaku Device'
	String get defaultDeviceName => 'Gagaku Device';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Sync Status'
	String get status => 'Sync Status';

	/// en: 'Disabled'
	String get statusDisabled => 'Disabled';

	/// en: 'Initializing'
	String get statusInitializing => 'Initializing';

	/// en: 'Synchronized'
	String get statusClean => 'Synchronized';

	/// en: 'Local changes pending'
	String get statusPending => 'Local changes pending';

	/// en: 'Publishing'
	String get statusPublishing => 'Publishing';

	/// en: 'Applying remote data'
	String get statusPulling => 'Applying remote data';

	/// en: 'Storage unavailable; retry pending'
	String get statusOffline => 'Storage unavailable; retry pending';

	/// en: 'Incompatible or corrupt profile'
	String get statusIncompatible => 'Incompatible or corrupt profile';

	/// en: 'No valid snapshot found'
	String get statusNoValidSnapshot => 'No valid snapshot found';

	/// en: 'Remote profile disappeared; sync paused'
	String get statusProfileMissing => 'Remote profile disappeared; sync paused';

	/// en: 'Conflict requires resolution'
	String get statusForked => 'Conflict requires resolution';

	/// en: 'Synchronized with cleanup warning'
	String get statusCleanupWarning => 'Synchronized with cleanup warning';

	/// en: 'Stopped'
	String get statusDisposed => 'Stopped';

	/// en: 'Profile: $id'
	String profileId({required Object id}) => 'Profile: ${id}';

	/// en: 'Device: $id'
	String deviceId({required Object id}) => 'Device: ${id}';

	/// en: 'Directory: $path'
	String location({required Object path}) => 'Directory: ${path}';

	/// en: 'Document tree: $uri'
	String documentLocation({required Object uri}) => 'Document tree: ${uri}';

	/// en: 'Last pull: $time'
	String lastPull({required Object time}) => 'Last pull: ${time}';

	/// en: 'Last publication: $time'
	String lastPublish({required Object time}) => 'Last publication: ${time}';

	/// en: 'Never'
	String get never => 'Never';

	/// en: '$count local change(s) pending'
	String pending({required Object count}) => '${count} local change(s) pending';

	/// en: 'Error: $message'
	String error({required Object message}) => 'Error: ${message}';

	/// en: 'Sync Now'
	String get syncNow => 'Sync Now';

	/// en: 'Retry Now'
	String get retryNow => 'Retry Now';

	/// en: 'Resolve Conflict'
	String get conflict => 'Resolve Conflict';

	/// en: 'Choose one complete snapshot. Timestamps are informational and never decide the winner.'
	String get conflictSub => 'Choose one complete snapshot. Timestamps are informational and never decide the winner.';

	/// en: 'Device: $device'
	String branchDevice({required Object device}) => 'Device: ${device}';

	/// en: 'Revision: $revision'
	String branchRevision({required Object revision}) => 'Revision: ${revision}';

	/// en: 'Created: $time'
	String branchCreated({required Object time}) => 'Created: ${time}';

	/// en: 'Payload: $hash'
	String branchHash({required Object hash}) => 'Payload: ${hash}';

	/// en: 'Use This Snapshot'
	String get useBranch => 'Use This Snapshot';

	/// en: 'Use this complete snapshot and publish a resolution that supersedes every branch?'
	String get useBranchConfirm => 'Use this complete snapshot and publish a resolution that supersedes every branch?';

	/// en: 'Export Backup'
	String get exportBranch => 'Export Backup';

	/// en: 'Conflict snapshot exported'
	String get exportSuccess => 'Conflict snapshot exported';

	/// en: 'Known Devices'
	String get devices => 'Known Devices';

	/// en: 'This device'
	String get thisDevice => 'This device';

	/// en: 'Retire Device'
	String get retire => 'Retire Device';

	/// en: 'Delete this device's remote snapshot namespace? An offline installation may recreate it later.'
	String get retireConfirm => 'Delete this device\'s remote snapshot namespace? An offline installation may recreate it later.';

	/// en: 'Disable Sync'
	String get disable => 'Disable Sync';

	/// en: 'Stops automatic synchronization but keeps this device identity and profile configuration.'
	String get disableSub => 'Stops automatic synchronization but keeps this device identity and profile configuration.';

	/// en: 'Disable synchronization on this device without deleting remote data?'
	String get disableConfirm => 'Disable synchronization on this device without deleting remote data?';

	/// en: 'Resume Sync'
	String get resume => 'Resume Sync';

	/// en: 'Reconnect using this device's existing identity and profile configuration.'
	String get resumeSub => 'Reconnect using this device\'s existing identity and profile configuration.';

	/// en: 'Sync was paused because the established remote profile disappeared. Restore it and resume, or forget this configuration if deletion was intentional.'
	String get profileMissingSub => 'Sync was paused because the established remote profile disappeared. Restore it and resume, or forget this configuration if deletion was intentional.';

	/// en: 'Forget Sync Configuration'
	String get forget => 'Forget Sync Configuration';

	/// en: 'Keep remote data but remove this device's saved profile and identity.'
	String get forgetSub => 'Keep remote data but remove this device\'s saved profile and identity.';

	/// en: 'Forget this device's sync configuration? Joining later will create a new device identity; remote data will not be deleted.'
	String get forgetConfirm => 'Forget this device\'s sync configuration? Joining later will create a new device identity; remote data will not be deleted.';

	/// en: 'Repair / Clean Remote Files'
	String get repair => 'Repair / Clean Remote Files';

	/// en: 'Delete invalid snapshots and snapshots beyond the newest two for every device in this validated profile?'
	String get repairConfirm => 'Delete invalid snapshots and snapshots beyond the newest two for every device in this validated profile?';

	/// en: 'Delete Remote Profile'
	String get reset => 'Delete Remote Profile';

	/// en: 'Permanently delete every Gagaku snapshot and profile metadata in this validated sync directory?'
	String get resetConfirm => 'Permanently delete every Gagaku snapshot and profile metadata in this validated sync directory?';

	/// en: 'Deleted $count remote object(s)'
	String deletedCount({required Object count}) => 'Deleted ${count} remote object(s)';

	/// en: '$count object(s) could not be deleted'
	String failureCount({required Object count}) => '${count} object(s) could not be deleted';

	/// en: 'Sync operation failed: $error'
	String operationFailed({required Object error}) => 'Sync operation failed: ${error}';

	/// en: 'Choose a filesystem directory'
	String get directoryRequired => 'Choose a filesystem directory';
}

// Path: chapterFeed
class Translations$chapterFeed$en {
	Translations$chapterFeed$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Latest Updates'
	String get latestUpdates => 'Latest Updates';

	/// en: 'Updates'
	String get updates => 'Updates';

	/// en: 'Updating Feed'
	String get updatingFeed => 'Updating Feed';

	/// en: 'Updating: $item'
	String updatingItem({required Object item}) => 'Updating: ${item}';

	/// en: 'Update complete!'
	String get done => 'Update complete!';

	/// en: 'Stop Update'
	String get stop => 'Stop Update';

	/// en: 'Stopping Update...'
	String get stopping => 'Stopping Update...';

	/// en: 'Failed to update: $item'
	String updateFailed({required Object item}) => 'Failed to update: ${item}';

	/// en: 'Reason: $reason'
	String failureReason({required Object reason}) => 'Reason: ${reason}';

	/// en: 'Update required! No feed data or data out of date'
	String get updateRequired => 'Update required! No feed data or data out of date';
}

// Path: updates
class Translations$updates$en {
	Translations$updates$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Check for Updates'
	String get checkForUpdates => 'Check for Updates';

	/// en: 'Check for new versions on startup'
	String get checkForUpdatesSub => 'Check for new versions on startup';

	/// en: 'Update Channel'
	String get updateChannel => 'Update Channel';

	/// en: 'Choose which releases to check for'
	String get updateChannelSub => 'Choose which releases to check for';

	/// en: 'Stable'
	String get channelStable => 'Stable';

	/// en: 'Beta'
	String get channelBeta => 'Beta';

	/// en: 'Check Frequency'
	String get checkFrequency => 'Check Frequency';

	/// en: 'How often to check for updates'
	String get checkFrequencySub => 'How often to check for updates';

	/// en: 'Every hour'
	String get freqHourly => 'Every hour';

	/// en: 'Once per day'
	String get freqDaily => 'Once per day';

	/// en: 'Once per week'
	String get freqWeekly => 'Once per week';

	/// en: 'Once per month'
	String get freqMonthly => 'Once per month';

	/// en: 'Check Now'
	String get checkNow => 'Check Now';

	/// en: 'Check for updates immediately, regardless of check frequency'
	String get checkNowSub => 'Check for updates immediately, regardless of check frequency';

	/// en: 'No new updates found'
	String get noUpdatesFound => 'No new updates found';

	/// en: 'Could not check for updates'
	String get checkFailed => 'Could not check for updates';

	/// en: 'Update Available'
	String get updateAvailableTitle => 'Update Available';

	/// en: 'Update available'
	String get updateAvailableSnack => 'Update available';

	/// en: 'View'
	String get viewUpdate => 'View';

	/// en: 'A new version is available. Current: $currentVersion Available: $newVersion'
	String updateAvailableBody({required Object currentVersion, required Object newVersion}) => 'A new version is available.\nCurrent: ${currentVersion}\nAvailable: ${newVersion}';

	/// en: 'A new dev-preview is available. Your build: $currentVersion Latest: $latestVersion'
	String updateAvailableBetaBody({required Object currentVersion, required Object latestVersion}) => 'A new dev-preview is available.\nYour build: ${currentVersion}\nLatest: ${latestVersion}';

	/// en: 'Download'
	String get download => 'Download';

	/// en: 'Download and update'
	String get downloadAndUpdate => 'Download and update';

	/// en: 'Gagaku Update'
	String get updatingTitle => 'Gagaku Update';

	/// en: 'Preparing update...'
	String get preparingUpdate => 'Preparing update...';

	/// en: 'Downloading update...'
	String get downloadingUpdate => 'Downloading update...';

	/// en: '$downloaded of $total ($percent%)'
	String downloadProgress({required Object downloaded, required Object total, required Object percent}) => '${downloaded} of ${total} (${percent}%)';

	/// en: 'Verifying update...'
	String get verifyingUpdate => 'Verifying update...';

	/// en: 'Updating...'
	String get updating => 'Updating...';

	/// en: 'Permission to install updates was not granted.'
	String get installPermissionDenied => 'Permission to install updates was not granted.';

	/// en: 'The update could not be downloaded. Check your connection and try again.'
	String get downloadFailed => 'The update could not be downloaded. Check your connection and try again.';

	/// en: 'The downloaded update could not be verified. Please try again.'
	String get verificationFailed => 'The downloaded update could not be verified. Please try again.';

	/// en: 'Android's package installer could not be opened.'
	String get installerFailed => 'Android\'s package installer could not be opened.';

	/// en: 'The update was not completed. You can retry or close this dialog.'
	String get installNotCompleted => 'The update was not completed. You can retry or close this dialog.';

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'Not Now'
	String get notNow => 'Not Now';

	/// en: 'Ignore This Version'
	String get ignoreThisVersion => 'Ignore This Version';
}

// Path: localLibrary.settings
class Translations$localLibrary$settings$en {
	Translations$localLibrary$settings$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Manga Library Path'
	String get libraryPath => 'Manga Library Path';
}

// Path: localLibrary.errors
class Translations$localLibrary$errors$en {
	Translations$localLibrary$errors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Permissions denied'
	String get permissionDenied => 'Permissions denied';

	/// en: 'Library is empty!'
	String get emptyLibrary => 'Library is empty!';

	/// en: 'Library directory not set!'
	String get pathNotSet => 'Library directory not set!';
}

// Path: localLibrary.sort
class Translations$localLibrary$sort$en {
	Translations$localLibrary$sort$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Name descending'
	String get name_desc => 'Name descending';

	/// en: 'Name ascending'
	String get name_asc => 'Name ascending';

	/// en: 'Modified descending'
	String get modified_desc => 'Modified descending';

	/// en: 'Modified ascending'
	String get modified_asc => 'Modified ascending';
}

// Path: webSources.supportedUrl
class Translations$webSources$supportedUrl$en {
	Translations$webSources$supportedUrl$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Supported URLs'
	String get text => 'Supported URLs';

	/// en: 'Supported URLs:$arg'
	String arg({required Object arg}) => '${_root.webSources.supportedUrl.text}:${arg}';
}

// Path: webSources.settings
class Translations$webSources$settings$en {
	Translations$webSources$settings$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Favorite Categories'
	String get categories => 'Favorite Categories';

	/// en: 'Set up favourite list categories'
	String get categoriesDesc => 'Set up favourite list categories';

	/// en: 'Add New Category'
	String get newCategory => '${_root.ui.addNew} Category';

	/// en: 'Add Category'
	String get addCategory => '${_root.ui.add} Category';

	/// en: 'Rename Category'
	String get renameCategory => '${_root.ui.rename} Category';

	/// en: 'Category name'
	String get categoryName => 'Category name';

	/// en: 'Category name cannot be empty'
	String get emptyCategoryWarning => 'Category name cannot be empty';

	/// en: 'Category name already used'
	String get usedCategoryWarning => 'Category name already used';

	/// en: 'Categories to Update'
	String get categoriesToUpdate => 'Categories to Update';

	/// en: 'Select categories which manga will be updated in Updates view'
	String get categoriesToUpdateDesc => 'Select categories which manga will be updated in Updates view';

	/// en: 'Delete Category'
	String get categoryDelete => '${_root.ui.delete} Category';

	/// en: 'Deleting a category will remove all items in it'
	String get categoryDeleteWarn => 'Deleting a category will remove all items in it';

	/// en: 'Clear All Extension Settings'
	String get clearAll => 'Clear All Extension Settings';

	/// en: 'Clears all extension settings. Recommended when replacing or upgrading extensions.'
	String get clearAllDesc => 'Clears all extension settings. Recommended when replacing or upgrading extensions.';

	/// en: 'Are you sure you want to delete all extension settings?'
	String get clearAllWarning => 'Are you sure you want to delete all extension settings?';

	/// en: 'Settings Cleared'
	String get clearSuccess => 'Settings Cleared';

	/// en: 'Migrate Extension Data'
	String get migrateExtension => 'Migrate Extension Data';

	/// en: 'Migrate all data from one extension to another.'
	String get migrateExtensionDesc => 'Migrate all data from one extension to another.';

	/// en: 'Old Extension'
	String get oldExtensionId => 'Old Extension';

	/// en: 'New Extension'
	String get newExtensionId => 'New Extension';

	/// en: 'Verify the migration details before proceeding.'
	String get verifyMigration => 'Verify the migration details before proceeding.';

	/// en: 'Choose an extension'
	String get chooseExtension => 'Choose an extension';

	/// en: 'Data migrated. Please completely restart the app for the changes to take effect.'
	String get migrateSuccess => 'Data migrated. Please completely restart the app for the changes to take effect.';

	/// en: 'Prune Unused Data'
	String get pruneExtension => 'Prune Unused Data';

	/// en: 'Remove unused extension settings, read markers for items not in your history, and tracker links to uninstalled extensions.'
	String get pruneExtensionDesc => 'Remove unused extension settings, read markers for items not in your history, and tracker links to uninstalled extensions.';

	/// en: 'Data to be removed:'
	String get pruneSummary => 'Data to be removed:';

	/// en: 'Extension States: $count'
	String pruneState({required Object count}) => 'Extension States: ${count}';

	/// en: 'Secure States: $count'
	String pruneSecureState({required Object count}) => 'Secure States: ${count}';

	/// en: 'Read Markers: $count'
	String pruneReadMarkers({required Object count}) => 'Read Markers: ${count}';

	/// en: 'Tracker Links: $count'
	String pruneTrackerLinks({required Object count}) => 'Tracker Links: ${count}';

	/// en: 'Queued Tracker Updates: $count'
	String pruneTrackerQueue({required Object count}) => 'Queued Tracker Updates: ${count}';

	/// en: 'No unused data found.'
	String get pruneEmpty => 'No unused data found.';

	/// en: 'Data successfully pruned.'
	String get pruneSuccess => 'Data successfully pruned.';
}

// Path: webSources.repo
class Translations$webSources$repo$en {
	Translations$webSources$repo$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Manage Repos'
	String get manage => 'Manage Repos';

	/// en: 'Add New Repo'
	String get newRepo => '${_root.ui.addNew} Repo';

	/// en: 'View in browser'
	String get browser => 'View in browser';

	/// en: 'Add Repo'
	String get add => '${_root.ui.add} Repo';

	/// en: 'Are you sure you want to add the repo ${repo} from ${url}?'
	String addConfirm({required Object repo, required Object url}) => 'Are you sure you want to add the repo ${repo} from ${url}?';

	/// en: 'Ensure that you are only adding trusted sources!'
	String get addWarning => 'Ensure that you are only adding trusted sources!';

	/// en: 'Repo URL'
	String get urlHint => 'Repo URL';

	/// en: 'Repo Name'
	String get nameHint => 'Repo Name';

	/// en: 'URL cannot be empty'
	String get urlEmptyWarning => 'URL cannot be empty';

	/// en: 'Name cannot be empty'
	String get nameEmptyWarning => 'Name cannot be empty';

	/// en: 'Must be a valid URL'
	String get urlInvalidWarning => 'Must be a valid URL';

	/// en: 'Repo added'
	String get repoAddOK => 'Repo added';

	/// en: 'Repo already exists'
	String get repoExists => 'Repo already exists';
}

// Path: webSources.source
class Translations$webSources$source$en {
	Translations$webSources$source$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Extension Settings'
	String get settings => 'Extension Settings';

	/// en: 'Open extension website'
	String get openWebsite => 'Open extension website';

	/// en: 'Reload extension'
	String get reload => 'Reload extension';

	/// en: 'Reload extension website'
	String get reloadWebsite => 'Reload extension website';

	/// en: 'Manual Cloudflare verification is required.'
	String get cloudflareManualRequired => 'Manual Cloudflare verification is required.';

	/// en: 'Resolve Cloudflare'
	String get cloudflareResolve => 'Resolve Cloudflare';

	/// en: 'Complete any verification shown by the website, then tap Done.'
	String get cloudflareInstructions => 'Complete any verification shown by the website, then tap Done.';

	/// en: 'Done'
	String get cloudflareComplete => 'Done';

	/// en: 'Could not save the browser session. Try again after the website finishes loading.'
	String get cloudflareCaptureFailed => 'Could not save the browser session. Try again after the website finishes loading.';

	/// en: 'Extension Manager'
	String get manager => 'Extension Manager';

	/// en: 'No repos nor extensions installed!'
	String get noDataWarning => 'No repos nor extensions installed!';

	/// en: 'Refresh repos'
	String get refresh => 'Refresh repos';

	/// en: 'Delete $arg'
	String delete({required Object arg}) => '${_root.ui.delete} ${arg}';

	/// en: 'Extension disabled'
	String get sourceDeleteOK => 'Extension disabled';

	/// en: 'Extension enabled'
	String get sourceAddOK => 'Extension enabled';

	/// en: 'Tracker'
	String get tracker => 'Tracker';

	late final Translations$webSources$source$install$en install = Translations$webSources$source$install$en.internal(_root);
}

// Path: webSources.trackers
class Translations$webSources$trackers$en {
	Translations$webSources$trackers$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Trackers'
	String get title => 'Trackers';

	/// en: 'Tracker accounts and pending progress updates'
	String get settingsDesc => 'Tracker accounts and pending progress updates';

	/// en: 'No tracker extensions are installed. Trackers such as AniList can be installed from the Extension Manager.'
	String get noneInstalled => 'No tracker extensions are installed. Trackers such as AniList can be installed from the Extension Manager.';

	/// en: 'Pause tracker updates'
	String get pauseUpdates => 'Pause tracker updates';

	/// en: 'Stop reporting chapter reads to linked trackers'
	String get pauseUpdatesDesc => 'Stop reporting chapter reads to linked trackers';

	/// en: 'Account settings'
	String get account => 'Account settings';

	/// en: 'Pending: $count'
	String pendingCount({required Object count}) => 'Pending: ${count}';

	/// en: 'Failed: $count'
	String failedCount({required Object count}) => 'Failed: ${count}';

	/// en: 'Syncing…'
	String get syncing => 'Syncing…';

	/// en: 'Last sync: $time'
	String lastSync({required Object time}) => 'Last sync: ${time}';

	/// en: 'Not synced yet'
	String get notSynced => 'Not synced yet';

	/// en: 'Last error: $error'
	String lastError({required Object error}) => 'Last error: ${error}';

	/// en: 'The tracker rejected $count update(s)'
	String rejectedUpdates({required Object count}) => 'The tracker rejected ${count} update(s)';

	/// en: 'Retrying $time'
	String retryAt({required Object time}) => 'Retrying ${time}';

	/// en: 'Sync now'
	String get syncNow => 'Sync now';

	/// en: 'Retry failed'
	String get retryFailed => 'Retry failed';

	/// en: 'Discard failed'
	String get discardFailed => 'Discard failed';

	/// en: 'Discard $count failed updates for $tracker? They will not be sent.'
	String discardFailedWarning({required Object count, required Object tracker}) => 'Discard ${count} failed updates for ${tracker}? They will not be sent.';

	/// en: 'Tracking'
	String get tracking => 'Tracking';

	/// en: 'Manage trackers'
	String get manageTrackers => 'Manage trackers';

	/// en: 'Not linked'
	String get notLinked => 'Not linked';

	/// en: 'Link'
	String get link => 'Link';

	/// en: 'Change'
	String get changeLink => 'Change';

	/// en: 'Unlink'
	String get unlink => 'Unlink';

	/// en: 'Stop tracking this series on $tracker? Its pending updates are discarded.'
	String unlinkWarning({required Object tracker}) => 'Stop tracking this series on ${tracker}? Its pending updates are discarded.';

	/// en: 'Edit progress'
	String get editProgress => 'Edit progress';

	/// en: 'Ch. $chapter'
	String chapterProgress({required Object chapter}) => 'Ch. ${chapter}';

	/// en: 'Rating: $rating'
	String rating({required Object rating}) => 'Rating: ${rating}';

	/// en: 'Not on your list yet'
	String get notOnList => 'Not on your list yet';

	/// en: 'Link on $tracker'
	String linkOn({required Object tracker}) => 'Link on ${tracker}';

	/// en: 'Search $tracker'
	String searchHint({required Object tracker}) => 'Search ${tracker}';

	/// en: 'No results'
	String get noResults => 'No results';

	/// en: 'Linked to $title'
	String linked({required Object title}) => 'Linked to ${title}';
}

// Path: reader.direction
class Translations$reader$direction$en {
	Translations$reader$direction$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Left to Right'
	String get leftToRight => 'Left to Right';

	/// en: 'Right to Left'
	String get rightToLeft => 'Right to Left';
}

// Path: reader.format
class Translations$reader$format$en {
	Translations$reader$format$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Single'
	String get single => 'Single';

	/// en: 'Long Strip'
	String get longstrip => 'Long Strip';
}

// Path: mangadex.creator
class Translations$mangadex$creator$en {
	Translations$mangadex$creator$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Biography'
	String get biography => 'Biography';

	/// en: 'Follow'
	String get follow => 'Follow';

	/// en: 'Works'
	String get works => 'Works';
}

// Path: mangadex.listVisibility
class Translations$mangadex$listVisibility$en {
	Translations$mangadex$listVisibility$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Private'
	String get private => 'Private';

	/// en: 'Public'
	String get public => 'Public';
}

// Path: mangadex.settings
class Translations$mangadex$settings$en {
	Translations$mangadex$settings$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Chapter Language Filter'
	String get translatedLanguages => 'Chapter Language Filter';

	/// en: 'Show only chapters from these languages'
	String get translatedLanguagesDesc => 'Show only chapters from these languages';

	/// en: 'Original Language Filter'
	String get originalLanguage => 'Original Language Filter';

	/// en: 'Only show titles originally published in these languages. If no languages are selected, no filter will be applied'
	String get originalLanguageDesc => 'Only show titles originally published in these languages. If no languages are selected, no filter will be applied';

	/// en: 'Content Filter'
	String get contentRating => 'Content Filter';

	/// en: 'Data Saver'
	String get dataSaver => 'Data Saver';

	/// en: 'Blocked Groups'
	String get groupBlacklist => 'Blocked Groups';
}

// Path: mangadex.sort
class Translations$mangadex$sort$en {
	Translations$mangadex$sort$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Worst Match'
	String get relevance_asc => 'Worst Match';

	/// en: 'Best Match'
	String get relevance_desc => 'Best Match';

	/// en: 'Fewest Follows'
	String get followedCount_asc => 'Fewest Follows';

	/// en: 'Most Follows'
	String get followedCount_desc => 'Most Follows';

	/// en: 'Oldest Upload'
	String get latestUploadedChapter_asc => 'Oldest Upload';

	/// en: 'Latest Upload'
	String get latestUploadedChapter_desc => 'Latest Upload';

	/// en: 'Oldest Update'
	String get updatedAt_asc => 'Oldest Update';

	/// en: 'Latest Update'
	String get updatedAt_desc => 'Latest Update';

	/// en: 'Oldest Added'
	String get createdAt_asc => 'Oldest Added';

	/// en: 'Recently Added'
	String get createdAt_desc => 'Recently Added';

	/// en: 'Year Ascending'
	String get year_asc => 'Year Ascending';

	/// en: 'Year Descending'
	String get year_desc => 'Year Descending';

	/// en: 'Title Ascending'
	String get title_asc => 'Title Ascending';

	/// en: 'Title Descending'
	String get title_desc => 'Title Descending';

	/// en: 'Lowest Rating'
	String get rating_asc => 'Lowest Rating';

	/// en: 'Highest Rating'
	String get rating_desc => 'Highest Rating';

	/// en: 'Oldest Publish'
	String get publishAt_asc => 'Oldest Publish';

	/// en: 'Latest Publish'
	String get publishAt_desc => 'Latest Publish';

	/// en: 'Oldest Readable'
	String get readableAt_asc => 'Oldest Readable';

	/// en: 'Latest Readable'
	String get readableAt_desc => 'Latest Readable';

	/// en: 'Volume Ascending'
	String get volume_asc => 'Volume Ascending';

	/// en: 'Volume Descending'
	String get volume_desc => 'Volume Descending';

	/// en: 'Chapter Ascending'
	String get chapter_asc => 'Chapter Ascending';

	/// en: 'Chapter Descending'
	String get chapter_desc => 'Chapter Descending';
}

// Path: webSources.source.install
class Translations$webSources$source$install$en {
	Translations$webSources$source$install$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Install Extensions'
	String get title => 'Install Extensions';

	/// en: 'Only install extensions from sources you trust. Are you sure you want to install these extensions?'
	String get warning => 'Only install extensions from sources you trust. Are you sure you want to install these extensions?';

	/// en: 'Already installed'
	String get alreadyInstalled => 'Already installed';

	/// en: '${count} extension(s) installed.'
	String success({required Object count}) => '${count} extension(s) installed.';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'navigation.read' => 'Read',
			'navigation.expand' => 'Expand navigation',
			'navigation.collapse' => 'Collapse navigation',
			'navigation.openMenu' => 'Open navigation',
			'navigation.menuUpdateAvailable' => 'Open navigation: update available',
			'navigation.globalSettings' => 'Settings',
			'navigation.mangaDex' => 'MangaDex',
			'about.flutter' => ({required Object version}) => 'Flutter: ${version}',
			'about.dart' => ({required Object version}) => 'Dart: ${version}',
			'about.builtOn' => ({required Object timestamp}) => 'Built on: ${timestamp}',
			'about.license' => 'License: MIT',
			'about.sourceCode' => 'Source code on GitHub',
			'ui.add' => 'Add',
			'ui.addNew' => 'Add New',
			'ui.pageOfTotal' => ({required Object current, required Object total}) => 'Page ${current} of ${total}',
			'ui.go' => 'Go',
			'ui.ok' => 'Ok',
			'ui.cancel' => 'Cancel',
			'ui.submit' => 'Submit',
			'ui.yes' => 'Yes',
			'ui.no' => 'No',
			'ui.none' => 'None',
			'ui.block' => 'Block',
			'ui.unblock' => 'Unblock',
			'ui.follow' => 'Follow',
			'ui.unfollow' => 'Unfollow',
			'ui.create' => 'Create',
			'ui.edit' => 'Edit',
			'ui.edited' => 'Edited',
			'ui.save' => 'Save',
			'ui.delete' => 'Delete',
			'ui.rename' => 'Rename',
			'ui.clear' => 'Clear',
			'ui.gridView' => 'Grid view',
			'ui.listView' => 'List view',
			'ui.detailedView' => 'Detailed view',
			'ui.gridSize' => 'Grid Size',
			'ui.loadingDot' => 'Loading...',
			'ui.copyClipboard' => 'Copied to clipboard!',
			'ui.pasteClipboard' => 'Paste from Clipboard',
			'ui.dragHint' => 'Hint: Drag to reorder',
			'ui.retry' => 'Retry',
			'ui.irreversibleWarning' => 'NOTE: THIS ACTION IS IRREVERSIBLE',
			'ui.filterItems' => 'Filter Items',
			'ui.allLocales' => 'All Locales',
			'ui.selected' => ({required Object count}) => '${count} Selected',
			'ui.unknown' => 'Unknown',
			'ui.sureContinue' => 'Are you sure you want to continue?',
			'ui.scrollToTop' => 'Scroll to top',
			'ui.decrease' => 'Decrease',
			'ui.increase' => 'Increase',
			'errors.generic' => 'Error',
			'errors.notitles' => 'No titles',
			'errors.nolists' => 'No lists',
			'errors.norepos' => 'No repos',
			'errors.noitems' => 'No items',
			'errors.unsupportedUrl' => 'Unsupported URL',
			'errors.loginFail' => ({required Object reason}) => 'Failed to login: ${reason}',
			'errors.unsupportedSource' => 'Unsupported extension type',
			'errors.fetchFail' => 'Something went wrong while fetching a new page',
			'errors.pageNotFound' => 'Page Not Found',
			'errors.pageNotFoundArg' => ({required Object url}) => 'Can\'t find a page for: ${url}',
			'errors.failedLaunchUrl' => ({required Object url}) => 'Failed to launch ${url}',
			'errors.directoryPathUnavailable' => 'This folder is not on device storage. Choose a folder on internal storage or an SD card.',
			'auth.login' => 'Login',
			'auth.logout' => 'Logout',
			'auth.username' => 'Username',
			'auth.password' => 'Password',
			'auth.usernameEmptyWarning' => 'Username cannot be empty',
			'auth.passwordEmptyWarning' => 'Password cannot be empty',
			'auth.clientId' => 'Client ID',
			'auth.clientSecret' => 'Client Secret',
			'auth.clientIdEmptyWarning' => 'Client ID cannot be empty',
			'auth.clientSecretEmptyWarning' => 'Client Secret cannot be empty',
			'auth.fieldsEmptyWarning' => 'Username/Password/Client ID/Client Secret cannot be empty',
			'auth.loggedInAs' => ({required Object user}) => 'Logged in as: ${user}',
			'auth.authenticating' => 'Authenticating...',
			'auth.loginSuccess' => 'Login Successful',
			'auth.loginFailed' => ({required Object error}) => 'Login Failed: ${error}',
			'auth.loggingIn' => 'Logging in...',
			'auth.missingAccessToken' => 'The sign-in response did not include an access token.',
			'library' => 'Library',
			'history.text' => 'History',
			'history.clear' => 'Clear History',
			'history.clearWarning' => 'Are you sure you want to remove all history?',
			'localLibrary.text' => 'Local Library',
			'localLibrary.extractingArchive' => 'Extracting archive...',
			'localLibrary.loadingDir' => 'Loading directory...',
			'localLibrary.archiveUnreadableWarning' => 'This archive contains no readable images!',
			'localLibrary.dirUnreadableWarning' => 'This directory contains no readable images!',
			'localLibrary.settings.libraryPath' => 'Manga Library Path',
			'localLibrary.readArchive' => 'Read Archive',
			'localLibrary.readDocument' => 'Read Document',
			'localLibrary.documentOpenFailed' => 'This document could not be opened.',
			'localLibrary.documentExternalLinkBlocked' => 'External document links are disabled.',
			'localLibrary.documentPrevious' => 'Previous page or section',
			'localLibrary.documentNext' => 'Next page or section',
			'localLibrary.documentPreviousChapter' => 'Previous chapter',
			'localLibrary.documentNextChapter' => 'Next chapter',
			'localLibrary.documentContents' => 'Table of contents',
			'localLibrary.documentJumpPage' => 'Jump to page',
			'localLibrary.documentPage' => ({required Object current, required Object total}) => 'Page ${current} of ${total}',
			'localLibrary.documentChapter' => ({required Object number}) => 'Chapter ${number}',
			'localLibrary.documentJumpSection' => 'Jump within current section',
			'localLibrary.documentSectionProgress' => ({required Object percent}) => 'Position in current section: ${percent}%',
			'localLibrary.documentDecreaseText' => 'Decrease text size',
			'localLibrary.documentIncreaseText' => 'Increase text size',
			'localLibrary.documentResetText' => 'Reset text size',
			'localLibrary.documentScrollMode' => 'Use continuous scrolling',
			'localLibrary.documentPaginatedMode' => 'Use paginated mode',
			'localLibrary.noPathWarning' => 'No library directory set!',
			'localLibrary.setPath' => 'Set Library Directory',
			'localLibrary.scanning' => 'Scanning library...',
			'localLibrary.errors.permissionDenied' => 'Permissions denied',
			'localLibrary.errors.emptyLibrary' => 'Library is empty!',
			'localLibrary.errors.pathNotSet' => 'Library directory not set!',
			'localLibrary.sort.name_desc' => 'Name descending',
			'localLibrary.sort.name_asc' => 'Name ascending',
			'localLibrary.sort.modified_desc' => 'Modified descending',
			'localLibrary.sort.modified_asc' => 'Modified ascending',
			'webSources.text' => 'Web Sources',
			'webSources.home' => 'Home',
			'webSources.homepages' => 'Homepages',
			'webSources.openUrl' => 'Open URL',
			'webSources.openLink' => 'Open Link',
			'webSources.supportedUrl.text' => 'Supported URLs',
			'webSources.supportedUrl.arg' => ({required Object arg}) => '${_root.webSources.supportedUrl.text}:${arg}',
			'webSources.settings.categories' => 'Favorite Categories',
			'webSources.settings.categoriesDesc' => 'Set up favourite list categories',
			'webSources.settings.newCategory' => '${_root.ui.addNew} Category',
			'webSources.settings.addCategory' => '${_root.ui.add} Category',
			'webSources.settings.renameCategory' => '${_root.ui.rename} Category',
			'webSources.settings.categoryName' => 'Category name',
			'webSources.settings.emptyCategoryWarning' => 'Category name cannot be empty',
			'webSources.settings.usedCategoryWarning' => 'Category name already used',
			'webSources.settings.categoriesToUpdate' => 'Categories to Update',
			'webSources.settings.categoriesToUpdateDesc' => 'Select categories which manga will be updated in Updates view',
			'webSources.settings.categoryDelete' => '${_root.ui.delete} Category',
			'webSources.settings.categoryDeleteWarn' => 'Deleting a category will remove all items in it',
			'webSources.settings.clearAll' => 'Clear All Extension Settings',
			'webSources.settings.clearAllDesc' => 'Clears all extension settings. Recommended when replacing or upgrading extensions.',
			'webSources.settings.clearAllWarning' => 'Are you sure you want to delete all extension settings?',
			'webSources.settings.clearSuccess' => 'Settings Cleared',
			'webSources.settings.migrateExtension' => 'Migrate Extension Data',
			'webSources.settings.migrateExtensionDesc' => 'Migrate all data from one extension to another.',
			'webSources.settings.oldExtensionId' => 'Old Extension',
			'webSources.settings.newExtensionId' => 'New Extension',
			'webSources.settings.verifyMigration' => 'Verify the migration details before proceeding.',
			'webSources.settings.chooseExtension' => 'Choose an extension',
			'webSources.settings.migrateSuccess' => 'Data migrated. Please completely restart the app for the changes to take effect.',
			'webSources.settings.pruneExtension' => 'Prune Unused Data',
			'webSources.settings.pruneExtensionDesc' => 'Remove unused extension settings, read markers for items not in your history, and tracker links to uninstalled extensions.',
			'webSources.settings.pruneSummary' => 'Data to be removed:',
			'webSources.settings.pruneState' => ({required Object count}) => 'Extension States: ${count}',
			'webSources.settings.pruneSecureState' => ({required Object count}) => 'Secure States: ${count}',
			'webSources.settings.pruneReadMarkers' => ({required Object count}) => 'Read Markers: ${count}',
			'webSources.settings.pruneTrackerLinks' => ({required Object count}) => 'Tracker Links: ${count}',
			'webSources.settings.pruneTrackerQueue' => ({required Object count}) => 'Queued Tracker Updates: ${count}',
			'webSources.settings.pruneEmpty' => 'No unused data found.',
			'webSources.settings.pruneSuccess' => 'Data successfully pruned.',
			'webSources.repo.manage' => 'Manage Repos',
			'webSources.repo.newRepo' => '${_root.ui.addNew} Repo',
			'webSources.repo.browser' => 'View in browser',
			'webSources.repo.add' => '${_root.ui.add} Repo',
			'webSources.repo.addConfirm' => ({required Object repo, required Object url}) => 'Are you sure you want to add the repo ${repo} from ${url}?',
			'webSources.repo.addWarning' => 'Ensure that you are only adding trusted sources!',
			'webSources.repo.urlHint' => 'Repo URL',
			'webSources.repo.nameHint' => 'Repo Name',
			'webSources.repo.urlEmptyWarning' => 'URL cannot be empty',
			'webSources.repo.nameEmptyWarning' => 'Name cannot be empty',
			'webSources.repo.urlInvalidWarning' => 'Must be a valid URL',
			'webSources.repo.repoAddOK' => 'Repo added',
			'webSources.repo.repoExists' => 'Repo already exists',
			'webSources.source.settings' => 'Extension Settings',
			'webSources.source.openWebsite' => 'Open extension website',
			'webSources.source.reload' => 'Reload extension',
			'webSources.source.reloadWebsite' => 'Reload extension website',
			'webSources.source.cloudflareManualRequired' => 'Manual Cloudflare verification is required.',
			'webSources.source.cloudflareResolve' => 'Resolve Cloudflare',
			'webSources.source.cloudflareInstructions' => 'Complete any verification shown by the website, then tap Done.',
			'webSources.source.cloudflareComplete' => 'Done',
			'webSources.source.cloudflareCaptureFailed' => 'Could not save the browser session. Try again after the website finishes loading.',
			'webSources.source.manager' => 'Extension Manager',
			'webSources.source.noDataWarning' => 'No repos nor extensions installed!',
			'webSources.source.refresh' => 'Refresh repos',
			'webSources.source.delete' => ({required Object arg}) => '${_root.ui.delete} ${arg}',
			'webSources.source.sourceDeleteOK' => 'Extension disabled',
			'webSources.source.sourceAddOK' => 'Extension enabled',
			'webSources.source.tracker' => 'Tracker',
			'webSources.source.install.title' => 'Install Extensions',
			'webSources.source.install.warning' => 'Only install extensions from sources you trust. Are you sure you want to install these extensions?',
			'webSources.source.install.alreadyInstalled' => 'Already installed',
			'webSources.source.install.success' => ({required Object count}) => '${count} extension(s) installed.',
			'webSources.noSourcesWarning' => 'No extensions installed!',
			'webSources.noSearchableSourcesWarning' => 'No searchable extensions installed!',
			'webSources.sourceSearch' => 'Extension Search',
			'webSources.resetRead' => 'Reset Read Markers',
			'webSources.resetReadWarning' => 'Are you sure you want to reset all read markers for this manga?',
			'webSources.resetAllRead' => 'Reset all Read Markers',
			'webSources.resetAllReadWarning' => 'Are you sure you want to reset all read markers?',
			'webSources.favorites' => 'Favorites',
			'webSources.loadInstalledSourcesError' => 'Error loading installed sources',
			'webSources.searchWithExt' => 'Search with extensions',
			'webSources.historyHere' => 'Your manga browsing history appears here',
			'webSources.saveHistory' => 'Save History?',
			'webSources.cfRequired' => 'This extension requires CF bypass. It may not work correctly\nTry connecting to this page from a browser before installing this extension',
			'webSources.trackers.title' => 'Trackers',
			'webSources.trackers.settingsDesc' => 'Tracker accounts and pending progress updates',
			'webSources.trackers.noneInstalled' => 'No tracker extensions are installed. Trackers such as AniList can be installed from the Extension Manager.',
			'webSources.trackers.pauseUpdates' => 'Pause tracker updates',
			'webSources.trackers.pauseUpdatesDesc' => 'Stop reporting chapter reads to linked trackers',
			'webSources.trackers.account' => 'Account settings',
			'webSources.trackers.pendingCount' => ({required Object count}) => 'Pending: ${count}',
			'webSources.trackers.failedCount' => ({required Object count}) => 'Failed: ${count}',
			'webSources.trackers.syncing' => 'Syncing…',
			'webSources.trackers.lastSync' => ({required Object time}) => 'Last sync: ${time}',
			'webSources.trackers.notSynced' => 'Not synced yet',
			'webSources.trackers.lastError' => ({required Object error}) => 'Last error: ${error}',
			'webSources.trackers.rejectedUpdates' => ({required Object count}) => 'The tracker rejected ${count} update(s)',
			'webSources.trackers.retryAt' => ({required Object time}) => 'Retrying ${time}',
			'webSources.trackers.syncNow' => 'Sync now',
			'webSources.trackers.retryFailed' => 'Retry failed',
			'webSources.trackers.discardFailed' => 'Discard failed',
			'webSources.trackers.discardFailedWarning' => ({required Object count, required Object tracker}) => 'Discard ${count} failed updates for ${tracker}? They will not be sent.',
			'webSources.trackers.tracking' => 'Tracking',
			'webSources.trackers.manageTrackers' => 'Manage trackers',
			'webSources.trackers.notLinked' => 'Not linked',
			'webSources.trackers.link' => 'Link',
			'webSources.trackers.changeLink' => 'Change',
			'webSources.trackers.unlink' => 'Unlink',
			'webSources.trackers.unlinkWarning' => ({required Object tracker}) => 'Stop tracking this series on ${tracker}? Its pending updates are discarded.',
			'webSources.trackers.editProgress' => 'Edit progress',
			'webSources.trackers.chapterProgress' => ({required Object chapter}) => 'Ch. ${chapter}',
			'webSources.trackers.rating' => ({required Object rating}) => 'Rating: ${rating}',
			'webSources.trackers.notOnList' => 'Not on your list yet',
			'webSources.trackers.linkOn' => ({required Object tracker}) => 'Link on ${tracker}',
			'webSources.trackers.searchHint' => ({required Object tracker}) => 'Search ${tracker}',
			'webSources.trackers.noResults' => 'No results',
			'webSources.trackers.linked' => ({required Object title}) => 'Linked to ${title}',
			'search.text' => 'Search',
			'search.arg' => ({required Object arg}) => 'Search ${arg}',
			'search.filters' => 'Search Filters',
			'search.resetFilters' => 'Reset Filters',
			'search.applyFilters' => 'Apply Filters',
			'search.filterTags' => 'Filter tags',
			'search.otherOptions' => 'Other Options',
			'search.inclusion' => 'Inclusion Mode',
			'search.exclusion' => 'Exclusion Mode',
			'search.any' => 'Any',
			'search.advancedSearch' => 'Advanced Search...',
			'search.advanced_for' => ({required Object arg}) => 'Advanced search for \'${arg}\'...',
			'settings' => 'Settings',
			'arg_settings' => ({required Object arg}) => '${arg} ${_root.settings}',
			'saveSettings' => 'Save Settings',
			'num_manga' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} Manga', other: '${n} Manga', ), 
			'titles' => 'Titles',
			'num_titles' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} Title', other: '${n} Titles', ), 
			'feed' => 'Feed',
			'num_items' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} item', other: '${n} items', ), 
			'theme.mode' => 'Theme Mode',
			'theme.color' => 'Theme Color',
			'theme.light' => 'Light',
			'theme.dark' => 'Dark',
			'theme.system' => 'System Defined',
			'startup.section' => 'Startup Section',
			'startup.sectionSub' => 'Choose which section opens when Gagaku starts normally',
			'startup.mangadex' => 'MangaDex',
			'startup.webSources' => _root.webSources.text,
			'startup.localLibrary' => _root.localLibrary.text,
			'reader.direction.leftToRight' => 'Left to Right',
			'reader.direction.rightToLeft' => 'Right to Left',
			'reader.format.single' => 'Single',
			'reader.format.longstrip' => 'Long Strip',
			'reader.settings' => 'Reader Settings',
			'reader.togglePageSize' => 'Toggle Page Size',
			'reader.progressBar' => 'Progress Bar',
			'reader.swipeGestures' => 'Swipe Gestures',
			'reader.clickToTurn' => 'Click/Tap to Turn Page',
			'reader.precacheCount' => 'Page Preload',
			'reader.precacheMax' => 'Max (not recommended)',
			'reader.readExternal' => 'Read on external site:',
			'reader.gotoPage' => 'Go to page',
			'reader.pageCount' => ({required Object current, required Object total}) => 'Page ${current} of ${total}',
			'mangadex.home' => 'Home',
			'mangadex.myFeed' => 'My Feed',
			'mangadex.myLists' => 'My Lists',
			'mangadex.followedLists' => 'Followed Lists',
			'mangadex.popularNewTitles' => 'Popular New Titles',
			'mangadex.staffPicks' => 'Staff Picks',
			'mangadex.seasonal' => 'Seasonal',
			'mangadex.recentlyAdded' => 'Recently Added',
			'mangadex.byChapter' => 'By Chapter',
			'mangadex.byManga' => 'By Manga',
			'mangadex.localHistory' => 'Reading History (local)',
			'mangadex.createNewList' => 'Create New List',
			'mangadex.createNewListBtn' => '+ ${_root.mangadex.createNewList}',
			'mangadex.listName' => 'List Name',
			'mangadex.listFeed' => 'List Feed',
			'mangadex.listNameEmptyWarning' => 'List name cannot be empty',
			'mangadex.listNotExistError' => ({required Object id}) => 'List with ID ${id} does not exist!',
			'mangadex.editList' => '${_root.ui.edit} List',
			'mangadex.editListError' => ({required Object error}) => 'Failed to edit list: ${error}',
			'mangadex.createList' => '${_root.ui.create} List',
			'mangadex.deleteList' => '${_root.ui.delete} List',
			'mangadex.deleteListOk' => 'List deleted',
			'mangadex.deleteListError' => ({required Object error}) => 'Failed to delete list: ${error}',
			'mangadex.deleteListWarning' => ({required Object list}) => 'Are you sure you want to permanently delete \'${list}\'?',
			'mangadex.privateList' => 'Private list',
			'mangadex.newList' => 'New List',
			'mangadex.newListOk' => 'New list created',
			'mangadex.newListError' => ({required Object error}) => 'Failed to create list: ${error}',
			'mangadex.officialPub' => 'Official Publisher',
			'mangadex.groupDesc' => 'Group Description',
			'mangadex.groupTitles' => 'Group Titles',
			'mangadex.login' => 'Login to MangaDex',
			'mangadex.contentRating' => 'Content Rating',
			'mangadex.demographic' => 'Demographic',
			'mangadex.pubStatus' => 'Publication Status',
			'mangadex.trendingThisYear' => 'Trending this year',
			'mangadex.byPopularity' => 'By Popularity',
			'mangadex.tagTitles' => ({required Object tag}) => 'Browse all ${tag} titles',
			'mangadex.creator.biography' => 'Biography',
			'mangadex.creator.follow' => 'Follow',
			'mangadex.creator.works' => 'Works',
			'mangadex.visibility' => 'Visibility',
			'mangadex.listVisibility.private' => 'Private',
			'mangadex.listVisibility.public' => 'Public',
			'mangadex.addTitles' => '${_root.ui.add} ${_root.titles}',
			'mangadex.settings.translatedLanguages' => 'Chapter Language Filter',
			'mangadex.settings.translatedLanguagesDesc' => 'Show only chapters from these languages',
			'mangadex.settings.originalLanguage' => 'Original Language Filter',
			'mangadex.settings.originalLanguageDesc' => 'Only show titles originally published in these languages. If no languages are selected, no filter will be applied',
			'mangadex.settings.contentRating' => 'Content Filter',
			'mangadex.settings.dataSaver' => 'Data Saver',
			'mangadex.settings.groupBlacklist' => 'Blocked Groups',
			'mangadex.sort.relevance_asc' => 'Worst Match',
			'mangadex.sort.relevance_desc' => 'Best Match',
			'mangadex.sort.followedCount_asc' => 'Fewest Follows',
			'mangadex.sort.followedCount_desc' => 'Most Follows',
			'mangadex.sort.latestUploadedChapter_asc' => 'Oldest Upload',
			'mangadex.sort.latestUploadedChapter_desc' => 'Latest Upload',
			'mangadex.sort.updatedAt_asc' => 'Oldest Update',
			'mangadex.sort.updatedAt_desc' => 'Latest Update',
			'mangadex.sort.createdAt_asc' => 'Oldest Added',
			'mangadex.sort.createdAt_desc' => 'Recently Added',
			'mangadex.sort.year_asc' => 'Year Ascending',
			'mangadex.sort.year_desc' => 'Year Descending',
			'mangadex.sort.title_asc' => 'Title Ascending',
			'mangadex.sort.title_desc' => 'Title Descending',
			'mangadex.sort.rating_asc' => 'Lowest Rating',
			'mangadex.sort.rating_desc' => 'Highest Rating',
			'mangadex.sort.publishAt_asc' => 'Oldest Publish',
			'mangadex.sort.publishAt_desc' => 'Latest Publish',
			'mangadex.sort.readableAt_asc' => 'Oldest Readable',
			'mangadex.sort.readableAt_desc' => 'Latest Readable',
			'mangadex.sort.volume_asc' => 'Volume Ascending',
			'mangadex.sort.volume_desc' => 'Volume Descending',
			'mangadex.sort.chapter_asc' => 'Chapter Ascending',
			'mangadex.sort.chapter_desc' => 'Chapter Descending',
			'mangadex.ratings.0' => 'Remove Rating',
			'mangadex.ratings.1' => '(1) Appalling',
			'mangadex.ratings.2' => '(2) Horrible',
			'mangadex.ratings.3' => '(3) Very Bad',
			'mangadex.ratings.4' => '(4) Bad',
			'mangadex.ratings.5' => '(5) Average',
			'mangadex.ratings.6' => '(6) Fine',
			'mangadex.ratings.7' => '(7) Good',
			'mangadex.ratings.8' => '(8) Very Good',
			'mangadex.ratings.9' => '(9) Great',
			'mangadex.ratings.10' => '(10) Masterpiece',
			'mangaView.altTitles' => 'Alt. Titles',
			'mangaView.synopsis' => 'Synopsis',
			'mangaView.info' => 'Info',
			'mangaView.author' => 'Author',
			'mangaView.artist' => 'Artist',
			'mangaView.demographic' => 'Demographics',
			'mangaView.genre' => 'Genres',
			'mangaView.theme' => 'Themes',
			'mangaView.format' => 'Format',
			'mangaView.track' => 'Track',
			'mangaView.openOn' => ({required Object arg}) => 'Open on ${arg}',
			'mangaView.chapters' => 'Chapters',
			'mangaView.art' => 'Art',
			'mangaView.related' => 'Related',
			'mangaView.relatedTitles' => 'Related Titles',
			'mangaView.volume' => ({required Object n}) => 'Volume ${n}',
			'mangaView.noVolume' => 'No Volume',
			'mangaView.chapter' => ({required Object n}) => 'Chapter ${n}',
			'mangaView.officialRaw' => 'Official Raw',
			'mangaView.finalChapter' => 'Final Volume/Chapter',
			'mangaView.markAllVisibleAs' => ({required Object arg}) => 'Mark all visible as ${arg}',
			'mangaView.markAllAs' => ({required Object arg}) => 'Mark all as ${arg}',
			'mangaView.read' => 'read',
			'mangaView.unread' => 'unread',
			'mangaView.markAllWarning' => ({required Object arg}) => 'Are you sure you want to mark all visible chapters as ${arg}?',
			'mangaView.markAs' => ({required Object arg}) => 'Mark as ${arg}',
			'mangaView.copyLink' => 'Copy gagaku link',
			'readingStatus.remove' => 'Remove',
			'readingStatus.reading' => 'Reading',
			'readingStatus.on_hold' => 'On Hold',
			'readingStatus.plan_to_read' => 'Plan to Read',
			'readingStatus.dropped' => 'Dropped',
			'readingStatus.re_reading' => 'Re-reading',
			'readingStatus.completed' => 'Completed',
			'mangaStatus.completed' => 'Completed',
			'mangaStatus.ongoing' => 'Ongoing',
			'mangaStatus.cancelled' => 'Cancelled',
			'mangaStatus.hiatus' => 'Hiatus',
			'mangaActions.addToLibrary' => 'Add to Library',
			'mangaActions.follow' => 'Follow Manga',
			'mangaActions.unfollow' => 'Unfollow Manga',
			'mangaActions.favorite' => 'Add to Favorites',
			'mangaActions.removeHistory' => 'Remove from History',
			'mangaRelations.monochrome' => 'Monochrome',
			'mangaRelations.main_story' => 'Main Story',
			'mangaRelations.adapted_from' => 'Adapted from',
			'mangaRelations.based_on' => 'Based on',
			'mangaRelations.prequel' => 'Prequel',
			'mangaRelations.side_story' => 'Side story',
			'mangaRelations.doujinshi' => 'Doujinshi',
			'mangaRelations.same_franchise' => 'Same franchise',
			'mangaRelations.shared_universe' => 'Shared universe',
			'mangaRelations.sequel' => 'Sequel',
			'mangaRelations.spin_off' => 'Spinoff',
			'mangaRelations.alternate_story' => 'Alternate story',
			'mangaRelations.alternate_version' => 'Alternate version',
			'mangaRelations.preserialization' => 'Pre-serialization',
			'mangaRelations.colored' => 'Colored',
			'mangaRelations.serialization' => 'Serialization',
			'tracking.links' => 'Links',
			'tracking.discord' => 'Discord',
			'tracking.website' => 'Website',
			'tracking.twitter' => 'Twitter',
			'tracking.pixiv' => 'Pixiv',
			'tracking.youtube' => 'YouTube',
			'tracking.nothing' => 'Nothing here!',
			'contentRating.safe' => 'Safe',
			'contentRating.suggestive' => 'Suggestive',
			'contentRating.erotica' => 'Erotica',
			'contentRating.pornographic' => 'Pornographic',
			'language.en' => 'English',
			'language.ar' => 'Arabic',
			'language.az' => 'Azerbaijani',
			'language.bn' => 'Bengali',
			'language.bg' => 'Bulgarian',
			'language.my' => 'Burmese',
			'language.ca' => 'Catalan',
			'language.zh' => 'Chinese (Simp.)',
			'language.zh_hk' => 'Chinese (Trad.)',
			'language.hr' => 'Croatian',
			'language.cs' => 'Czech',
			'language.da' => 'Danish',
			'language.nl' => 'Dutch',
			'language.eo' => 'Esperanto',
			'language.et' => 'Estonian',
			'language.tl' => 'Filipino',
			'language.fi' => 'Finnish',
			'language.fr' => 'French',
			'language.ka' => 'Georgian',
			'language.de' => 'German',
			'language.el' => 'Greek',
			'language.he' => 'Hebrew',
			'language.hi' => 'Hindi',
			'language.hu' => 'Hungarian',
			'language.id' => 'Indonesian',
			'language.it' => 'Italian',
			'language.ja' => 'Japanese',
			'language.kk' => 'Kazakh',
			'language.ko' => 'Korean',
			'language.la' => 'Latin',
			'language.lt' => 'Lithuanian',
			'language.ms' => 'Malay',
			'language.mn' => 'Mongolian',
			'language.ne' => 'Nepali',
			'language.no' => 'Norwegian',
			'language.fa' => 'Persian',
			'language.pl' => 'Polish',
			'language.pt_br' => 'Portuguese (BR)',
			'language.pt' => 'Portuguese',
			'language.ro' => 'Romanian',
			'language.ru' => 'Russian',
			'language.sr' => 'Serbian',
			'language.sk' => 'Slovak',
			'language.es' => 'Spanish',
			'language.es_la' => 'Spanish (LATAM)',
			'language.sv' => 'Swedish',
			'language.ta' => 'Tamil',
			'language.th' => 'Thai',
			'language.tr' => 'Turkish',
			'language.uk' => 'Ukrainian',
			'language.vi' => 'Vietnam',
			'language.ja_ro' => 'Japanese (Romanized)',
			'language.ko_ro' => 'Korean (Romanized)',
			'language.zh_ro' => 'Chinese (Romanized)',
			'language.other' => 'Other',
			'colors.lime' => 'Lime',
			'colors.grey' => 'Grey',
			'colors.amber' => 'Amber',
			'colors.blue' => 'Blue',
			'colors.teal' => 'Teal',
			'colors.green' => 'Green',
			'colors.lightgreen' => 'Light Green',
			'colors.red' => 'Red',
			'colors.orange' => 'Orange',
			'colors.yellow' => 'Yellow',
			'colors.purple' => 'Purple',
			'cache.clear' => 'Clear Cache',
			'cache.clearSub' => 'Deletes all cached data. ONLY DO THIS IF YOU KNOW WHAT YOU ARE DOING!',
			'cache.clearWarning' => 'Are you sure you want to delete all cached data?',
			'cache.clearSuccess' => 'Cache cleared',
			'backup.data' => 'Backup Data',
			'backup.dataSub' => 'Backup all gagaku data and settings (excludes MangaDex login and local library files)',
			_ => null,
		} ?? switch (path) {
			'backup.restore' => 'Restore Backup',
			'backup.restoreWarning' => 'Restoring data from a backup file will overwrite all existing data. Are you sure you want to continue?',
			'backup.fromFile' => 'Restore Data from File',
			'backup.success' => 'Backup saved',
			'backup.restoreSuccess' => 'Backup restored',
			'backup.cancelled' => 'Backup cancelled',
			'backup.restoreCancelled' => 'Backup restore cancelled',
			'backup.restoreFail' => 'Backup restore failed',
			'backup.dataLocation' => 'Database Directory',
			'backup.dataLocSub' => 'Moves the live ObjectBox database after restart. This is not safe for concurrent multi-device synchronization; use Database Sync instead.',
			'backup.dataLocDefault' => 'Default',
			'sync.title' => 'Database Sync',
			'sync.description' => 'Automatically synchronizes all ObjectBox data through storage you control. Hive settings, credentials, local-library paths, and caches remain device-local.',
			'sync.disabled' => 'Disabled',
			'sync.configured' => 'Configured',
			'sync.filesystem' => 'Filesystem directory',
			'sync.documentTree' => 'Android document tree',
			'sync.createFilesystem' => 'Create Filesystem Profile',
			'sync.createFilesystemSub' => 'Choose an empty native filesystem directory and publish this device\'s data.',
			'sync.joinFilesystem' => 'Join Filesystem Profile',
			'sync.joinFilesystemSub' => 'Choose a native filesystem directory containing a Gagaku sync profile.',
			'sync.createDocumentTree' => 'Create Document Provider Profile',
			'sync.createDocumentTreeSub' => 'Choose an empty Android document tree, including a folder provided by Google Drive, and publish this device\'s data.',
			'sync.joinDocumentTree' => 'Join Document Provider Profile',
			'sync.joinDocumentTreeSub' => 'Choose an Android document tree containing a Gagaku sync profile.',
			'sync.deviceName' => 'Device Name',
			'sync.defaultDeviceName' => 'Gagaku Device',
			'sync.save' => 'Save',
			'sync.status' => 'Sync Status',
			'sync.statusDisabled' => 'Disabled',
			'sync.statusInitializing' => 'Initializing',
			'sync.statusClean' => 'Synchronized',
			'sync.statusPending' => 'Local changes pending',
			'sync.statusPublishing' => 'Publishing',
			'sync.statusPulling' => 'Applying remote data',
			'sync.statusOffline' => 'Storage unavailable; retry pending',
			'sync.statusIncompatible' => 'Incompatible or corrupt profile',
			'sync.statusNoValidSnapshot' => 'No valid snapshot found',
			'sync.statusProfileMissing' => 'Remote profile disappeared; sync paused',
			'sync.statusForked' => 'Conflict requires resolution',
			'sync.statusCleanupWarning' => 'Synchronized with cleanup warning',
			'sync.statusDisposed' => 'Stopped',
			'sync.profileId' => ({required Object id}) => 'Profile: ${id}',
			'sync.deviceId' => ({required Object id}) => 'Device: ${id}',
			'sync.location' => ({required Object path}) => 'Directory: ${path}',
			'sync.documentLocation' => ({required Object uri}) => 'Document tree: ${uri}',
			'sync.lastPull' => ({required Object time}) => 'Last pull: ${time}',
			'sync.lastPublish' => ({required Object time}) => 'Last publication: ${time}',
			'sync.never' => 'Never',
			'sync.pending' => ({required Object count}) => '${count} local change(s) pending',
			'sync.error' => ({required Object message}) => 'Error: ${message}',
			'sync.syncNow' => 'Sync Now',
			'sync.retryNow' => 'Retry Now',
			'sync.conflict' => 'Resolve Conflict',
			'sync.conflictSub' => 'Choose one complete snapshot. Timestamps are informational and never decide the winner.',
			'sync.branchDevice' => ({required Object device}) => 'Device: ${device}',
			'sync.branchRevision' => ({required Object revision}) => 'Revision: ${revision}',
			'sync.branchCreated' => ({required Object time}) => 'Created: ${time}',
			'sync.branchHash' => ({required Object hash}) => 'Payload: ${hash}',
			'sync.useBranch' => 'Use This Snapshot',
			'sync.useBranchConfirm' => 'Use this complete snapshot and publish a resolution that supersedes every branch?',
			'sync.exportBranch' => 'Export Backup',
			'sync.exportSuccess' => 'Conflict snapshot exported',
			'sync.devices' => 'Known Devices',
			'sync.thisDevice' => 'This device',
			'sync.retire' => 'Retire Device',
			'sync.retireConfirm' => 'Delete this device\'s remote snapshot namespace? An offline installation may recreate it later.',
			'sync.disable' => 'Disable Sync',
			'sync.disableSub' => 'Stops automatic synchronization but keeps this device identity and profile configuration.',
			'sync.disableConfirm' => 'Disable synchronization on this device without deleting remote data?',
			'sync.resume' => 'Resume Sync',
			'sync.resumeSub' => 'Reconnect using this device\'s existing identity and profile configuration.',
			'sync.profileMissingSub' => 'Sync was paused because the established remote profile disappeared. Restore it and resume, or forget this configuration if deletion was intentional.',
			'sync.forget' => 'Forget Sync Configuration',
			'sync.forgetSub' => 'Keep remote data but remove this device\'s saved profile and identity.',
			'sync.forgetConfirm' => 'Forget this device\'s sync configuration? Joining later will create a new device identity; remote data will not be deleted.',
			'sync.repair' => 'Repair / Clean Remote Files',
			'sync.repairConfirm' => 'Delete invalid snapshots and snapshots beyond the newest two for every device in this validated profile?',
			'sync.reset' => 'Delete Remote Profile',
			'sync.resetConfirm' => 'Permanently delete every Gagaku snapshot and profile metadata in this validated sync directory?',
			'sync.deletedCount' => ({required Object count}) => 'Deleted ${count} remote object(s)',
			'sync.failureCount' => ({required Object count}) => '${count} object(s) could not be deleted',
			'sync.operationFailed' => ({required Object error}) => 'Sync operation failed: ${error}',
			'sync.directoryRequired' => 'Choose a filesystem directory',
			'chapterFeed.latestUpdates' => 'Latest Updates',
			'chapterFeed.updates' => 'Updates',
			'chapterFeed.updatingFeed' => 'Updating Feed',
			'chapterFeed.updatingItem' => ({required Object item}) => 'Updating: ${item}',
			'chapterFeed.done' => 'Update complete!',
			'chapterFeed.stop' => 'Stop Update',
			'chapterFeed.stopping' => 'Stopping Update...',
			'chapterFeed.updateFailed' => ({required Object item}) => 'Failed to update: ${item}',
			'chapterFeed.failureReason' => ({required Object reason}) => 'Reason: ${reason}',
			'chapterFeed.updateRequired' => 'Update required! No feed data or data out of date',
			'updates.checkForUpdates' => 'Check for Updates',
			'updates.checkForUpdatesSub' => 'Check for new versions on startup',
			'updates.updateChannel' => 'Update Channel',
			'updates.updateChannelSub' => 'Choose which releases to check for',
			'updates.channelStable' => 'Stable',
			'updates.channelBeta' => 'Beta',
			'updates.checkFrequency' => 'Check Frequency',
			'updates.checkFrequencySub' => 'How often to check for updates',
			'updates.freqHourly' => 'Every hour',
			'updates.freqDaily' => 'Once per day',
			'updates.freqWeekly' => 'Once per week',
			'updates.freqMonthly' => 'Once per month',
			'updates.checkNow' => 'Check Now',
			'updates.checkNowSub' => 'Check for updates immediately, regardless of check frequency',
			'updates.noUpdatesFound' => 'No new updates found',
			'updates.checkFailed' => 'Could not check for updates',
			'updates.updateAvailableTitle' => 'Update Available',
			'updates.updateAvailableSnack' => 'Update available',
			'updates.viewUpdate' => 'View',
			'updates.updateAvailableBody' => ({required Object currentVersion, required Object newVersion}) => 'A new version is available.\nCurrent: ${currentVersion}\nAvailable: ${newVersion}',
			'updates.updateAvailableBetaBody' => ({required Object currentVersion, required Object latestVersion}) => 'A new dev-preview is available.\nYour build: ${currentVersion}\nLatest: ${latestVersion}',
			'updates.download' => 'Download',
			'updates.downloadAndUpdate' => 'Download and update',
			'updates.updatingTitle' => 'Gagaku Update',
			'updates.preparingUpdate' => 'Preparing update...',
			'updates.downloadingUpdate' => 'Downloading update...',
			'updates.downloadProgress' => ({required Object downloaded, required Object total, required Object percent}) => '${downloaded} of ${total} (${percent}%)',
			'updates.verifyingUpdate' => 'Verifying update...',
			'updates.updating' => 'Updating...',
			'updates.installPermissionDenied' => 'Permission to install updates was not granted.',
			'updates.downloadFailed' => 'The update could not be downloaded. Check your connection and try again.',
			'updates.verificationFailed' => 'The downloaded update could not be verified. Please try again.',
			'updates.installerFailed' => 'Android\'s package installer could not be opened.',
			'updates.installNotCompleted' => 'The update was not completed. You can retry or close this dialog.',
			'updates.close' => 'Close',
			'updates.notNow' => 'Not Now',
			'updates.ignoreThisVersion' => 'Ignore This Version',
			_ => null,
		};
	}
}

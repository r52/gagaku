import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

/// Keeps Android's predictive Back aware of routes in nested navigators.
///
/// When a dialog or page closes on the root navigator, that navigator reports
/// only whether it can pop itself. Pages pushed straight onto a shell route's
/// navigator are missed, so Android would close the app on the next Back
/// instead of popping them. This corrects the report using [GoRouterDelegate.canPop], which also
/// checks the nested navigators.
///
/// Place it above the [Router], such as in `MaterialApp.router`'s `builder`.
class RouterBackHandler extends StatelessWidget {
  const RouterBackHandler({
    super.key,
    required this.routerDelegate,
    required this.child,
  });

  final GoRouterDelegate routerDelegate;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return NotificationListener<NavigationNotification>(
      onNotification: (notification) {
        if (notification.canHandlePop || !routerDelegate.canPop()) return false;

        const NavigationNotification(canHandlePop: true).dispatch(context);
        return true;
      },
      child: child,
    );
  }
}

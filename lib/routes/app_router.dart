import 'package:edu_management/register.dart';
import 'package:edu_management/screens/boarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MyNavigatorObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    Logger.log(
      name: 'Push',
      'Pushed route: ${route.settings.name}, Previous route: ${previousRoute?.settings.name ?? 'none'}',
    );
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    Logger.log(
      name: 'Pop',
      'Popped route: ${route.settings.name}, Previous route: ${previousRoute?.settings.name ?? 'none'}',
    );
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    Logger.log(
      name: 'Replace',
      'Replaced route: ${newRoute?.settings.name}, Old route: ${oldRoute?.settings.name ?? 'none'}',
    );
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    Logger.log(
      name: 'Remove',
      'Removed route: ${route.settings.name}, Previous route: ${previousRoute?.settings.name ?? 'none'}',
    );
  }
}

final GoRouter router = GoRouter(
  navigatorKey: GlobalKeySingleton.instance.rootNavigatorKey,
  initialLocation: Routes.boarding,
  refreshListenable: LangSingleton.instance,
  observers: [MyNavigatorObserver()], // Add the observer here
  routes: <RouteBase>[
    // StatefulShellRoute.indexedStack(
    //   builder: (context, state, navigationShell) {
    //     return RootNavbar(
    //       state: state,
    //       navigationShell: navigationShell, 
    //     );
    //   },
    //   branches: [
        // StatefulShellBranch(
        //   preload: true, 
        //   navigatorKey: GlobalKeySingleton.instance.homeNavigatorKey,
        //   routes: [
        //     GoRoute(
        //       path: Routes.homeView,
        //       pageBuilder: (_, __) =>
        //           const NoTransitionPage(child: HomeView()),
        //     ),
        //   ],
        // ),
        // StatefulShellBranch(
        //   navigatorKey: GlobalKeySingleton.instance.settingNavigatorKey,
        //   routes: [
        //     GoRoute(
        //       path: Routes.settingView,
        //       pageBuilder: (_, __) =>
        //           const NoTransitionPage(child: SettingView()),
        //     ),
        //   ],
        // ),
    //   ],
    // ),
    GoRoute(path: Routes.boarding, builder: (_, __) => BoardingScreen()),
  ],
);
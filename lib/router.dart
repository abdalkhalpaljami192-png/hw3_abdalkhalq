import 'package:flutter/material.dart';
import 'package:hw_abdalkhalq/pages/chats_page.dart';
import 'package:hw_abdalkhalq/pages/error_page.dart';
import 'package:hw_abdalkhalq/constants/routes_names.dart';
import 'package:hw_abdalkhalq/pages/home_page.dart';
import 'package:hw_abdalkhalq/pages/settings_page.dart';
import 'package:hw_abdalkhalq/pages/user_profile_page.dart';

Route<dynamic> _errorRoute() {
  return MaterialPageRoute(
    builder: (_) {
      return const ErrorPage();
    },
  );
}

class RoManager {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.home:
        return MaterialPageRoute(builder: (_) => HomePage());

      case RouteNames.chats:
        if (settings.arguments is String) {
          final user = settings.arguments as String;
          return MaterialPageRoute(builder: (_) => ChatsPage(user: user));
        }
        return _errorRoute();

      case RouteNames.profile:
        return MaterialPageRoute(builder: (_) => UserProfilePage());

      case RouteNames.settings:
        return MaterialPageRoute(builder: (_) => SettingsPage());

      default:
        return _errorRoute();
    }
  }

  static void navTo(String routeName, {Object? arg}) {
    navigatorKey.currentState?.pushNamed(routeName, arguments: arg);
  }

  static void pop() {
    navigatorKey.currentState?.pop();
  }
}

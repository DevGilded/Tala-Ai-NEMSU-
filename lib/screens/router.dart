import 'package:flutter/material.dart';
import 'package:tala_ai/screens/landing_screen.dart';
import 'package:tala_ai/screens/login_screen.dart';
import 'package:tala_ai/screens/register_screen.dart';
import 'package:tala_ai/screens/starting_screen.dart';

// The AuthWrapper is no longer needed here since it is set as the 'home' of MaterialApp.
// import 'main.dart'; 

// A simple map that defines all the *other* routes in your app.
final Map<String, WidgetBuilder> routes = {
  // The '/' route is handled by the 'home' property in MaterialApp.
  '/landing': (context) => const LandingScreen(),
  '/starting': (context) => const StartingScreen(),
  '/login': (context) => const LoginScreen(),
  '/register': (context) => const RegisterScreen(),
};

class AppRouter {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'Rex');

  static BuildContext? get navigatorContext =>
      navigatorKey.currentState?.context;

  // A clean routing function for named routes.
  static Route<dynamic>? generateRoute(RouteSettings settings) {
    final builder = routes[settings.name];

    if (builder != null) {
      return MaterialPageRoute(
        builder: builder,
        settings: settings,
      );
    }

    // If a route is not found, you can decide what to do.
    // For example, show a 'not found' screen or navigate to a default screen.
    // Returning null will cause a Flutter error, which can be useful for debugging.
    return null;
  }
}

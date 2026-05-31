import 'package:flutter/material.dart';

import '../screens/login_screen.dart';
import '../screens/product_screen.dart';
import '../screens/result_screen.dart';

class AppRouter {
  static const String login = '/';
  static const String products = '/products';
  static const String results = '/results';

  static Route<dynamic> generateRoute(
    RouteSettings settings,
  ) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        );

      case products:
        return MaterialPageRoute(
          builder: (_) => const ProductScreen(),
        );

      case results:
        return MaterialPageRoute(
          builder: (_) => const ResultsScreen(),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Ruta no encontrada'),
            ),
          ),
        );
    }
  }
}
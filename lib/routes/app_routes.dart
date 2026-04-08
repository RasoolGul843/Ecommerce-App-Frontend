import 'package:ecommerce_app_frontend/view/authentication_screens/create_account_screen.dart';
import 'package:ecommerce_app_frontend/view/authentication_screens/login_account_screen.dart';
import 'package:flutter/material.dart';

class Routes {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case LoginAccountScreen.routeName:
        return MaterialPageRoute(builder: (_) => const LoginAccountScreen());

      case CreateAccountScreen.routeName:
        return MaterialPageRoute(builder: (_) => const CreateAccountScreen());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("No Route Found"))),
        );
    }
  }
}

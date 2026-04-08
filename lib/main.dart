import 'package:ecommerce_app_frontend/routes/app_routes.dart';
import 'package:ecommerce_app_frontend/veiwmodel/user_provider.dart';
import 'package:ecommerce_app_frontend/view/authentication_screens/login_account_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const EcommerceApp());
}

class EcommerceApp extends StatelessWidget {
  const EcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => UserProvider())],
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Ecommerce App',
            theme: ThemeData(primarySwatch: Colors.orange),
            onGenerateRoute: Routes.onGenerateRoute,
            initialRoute: LoginAccountScreen.routeName,
          );
        },
      ),
    );
  }
}

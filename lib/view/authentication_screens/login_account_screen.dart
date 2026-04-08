import 'package:ecommerce_app_frontend/veiwmodel/user_provider.dart';
import 'package:ecommerce_app_frontend/view/authentication_screens/create_account_screen.dart';
import 'package:ecommerce_app_frontend/view/components/custom_button.dart';
import 'package:ecommerce_app_frontend/view/components/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class LoginAccountScreen extends StatefulWidget {
  const LoginAccountScreen({super.key});
  static const String routeName = "/loginaccount";

  @override
  State<LoginAccountScreen> createState() => _LoginAccountScreenState();
}

class _LoginAccountScreenState extends State<LoginAccountScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Consumer<UserProvider>(
            builder: (context, userProvider, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 40.h),

                  /// Title
                  Text(
                    "Login to Account",
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8.h),

                  /// Subtitle
                  Text(
                    "Enter your credentials to continue",
                    style: TextStyle(color: Colors.grey, fontSize: 14.sp),
                  ),

                  SizedBox(height: 30.h),

                  /// Email Label
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Email Address",
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ),

                  SizedBox(height: 8.h),

                  /// Email Field
                  CustomTextField(
                    controller: emailController,
                    hintText: "name@example.com",
                  ),

                  SizedBox(height: 20.h),

                  /// Password Label
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Password"),
                      Text(
                        "Forgot password?",
                        style: TextStyle(color: Colors.blue),
                      ),
                    ],
                  ),

                  SizedBox(height: 8.h),

                  /// Password Field
                  CustomTextField(
                    controller: passwordController,
                    hintText: "••••••••",
                    isPassword: true,
                  ),

                  SizedBox(height: 30.h),

                  /// Login Button (UI only)
                  userProvider.loading
                      ? const CircularProgressIndicator()
                      : CustomButton(
                          text: "Login",
                          onTap: () {
                            final data = {
                              "email": emailController.text.trim(),
                              "password": passwordController.text.trim(),
                            };
                            userProvider.loginFunction(data, context);
                          },
                        ),

                  SizedBox(height: 20.h),

                  /// Divider Text
                  Text(
                    "Or continue with",
                    style: TextStyle(color: Colors.grey),
                  ),

                  SizedBox(height: 20.h),

                  /// Social Buttons
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 50.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/icons/google.png',
                                height: 24.h,
                                width: 24.w,
                              ),
                              SizedBox(width: 8.w),
                              Text("Google", style: TextStyle(fontSize: 16.sp)),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: Container(
                          height: 50.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/icons/apple.png',
                                height: 22.h,
                                width: 22.w,
                              ),
                              SizedBox(width: 8.w),
                              Text("Apple", style: TextStyle(fontSize: 16.sp)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20.h),

                  /// Signup Navigation
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an account? "),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacementNamed(
                            context,
                            CreateAccountScreen.routeName,
                          );
                        },
                        child: const Text(
                          "Sign up",
                          style: TextStyle(
                            color: Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

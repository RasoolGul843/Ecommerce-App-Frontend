import 'package:ecommerce_app_frontend/veiwmodel/user_provider.dart';
import 'package:ecommerce_app_frontend/view/authentication_screens/login_account_screen.dart';
import 'package:ecommerce_app_frontend/view/components/custom_button.dart';
import 'package:ecommerce_app_frontend/view/components/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});
  static const String routeName = "/signup";

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: SingleChildScrollView(
            child: Consumer<UserProvider>(
              builder: (context, userProvider, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 40.h),

                    /// Title
                    Text(
                      "Create Account",
                      style: TextStyle(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8.h),

                    /// Subtitle
                    Text(
                      "Enter your details to start your journey with us.",
                      style: TextStyle(color: Colors.grey, fontSize: 14.sp),
                    ),

                    SizedBox(height: 30.h),

                    /// FULL NAME
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Full Name",
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ),
                    SizedBox(height: 8.h),

                    CustomTextField(
                      controller: nameController,
                      hintText: "Rasool Gul",
                    ),

                    SizedBox(height: 10.h),

                    /// EMAIL
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Email Address",
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ),
                    SizedBox(height: 8.h),

                    CustomTextField(
                      controller: emailController,
                      hintText: "name@example.com",
                    ),

                    SizedBox(height: 10.h),

                    /// PASSWORD
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Password",
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ),
                    SizedBox(height: 8.h),

                    CustomTextField(
                      controller: passwordController,
                      hintText: "••••••••",
                      isPassword: true,
                    ),

                    SizedBox(height: 30.h),

                    /// BUTTON (UI only)
                    userProvider.loading
                        ? const CircularProgressIndicator()
                        : CustomButton(
                            text: "Create Account",
                            onTap: () {
                              print("hello");
                              final data = {
                                "fullname": nameController.text.trim(),
                                "email": emailController.text.trim(),
                                "password": passwordController.text.trim(),
                              };
                              context.read<UserProvider>().signUpFunction(
                                data,
                                context,
                              );
                            },
                          ),

                    SizedBox(height: 20.h),

                    /// Divider
                    Text("OR JOIN with", style: TextStyle(color: Colors.grey)),

                    SizedBox(height: 20.h),

                    /// SOCIAL BUTTONS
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
                                Text(
                                  "Google",
                                  style: TextStyle(fontSize: 16.sp),
                                ),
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
                                Text(
                                  "Apple",
                                  style: TextStyle(fontSize: 16.sp),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 20.h),

                    /// LOGIN NAVIGATION
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Already have an account? "),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacementNamed(
                              context,
                              LoginAccountScreen.routeName,
                            );
                          },
                          child: const Text(
                            "Login",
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
      ),
    );
  }
}

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:telecom_project/core/color/app_colors.dart';
import 'package:telecom_project/features/auth/controller/login_controller.dart';
import 'package:telecom_project/features/home/screens/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _mobileTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(249, 251, 251, 0.928),
      body: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10.r),
            ),
            padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 30.w),
            height: 600.h,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'asstes/images/money_icon.png',
                  height: 250.h,
                  width: 500.w,
                ),
                SizedBox(height: 50.h),
                Text(
                  'Welcome to our company',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.themColor,
                  ),
                ),
                SizedBox(height: 30.h),
                TextFormField(
                  style: TextStyle(color: AppColors.themColor),
                  controller: _mobileTEController,
                  cursorColor: AppColors.themColor,
                  decoration: InputDecoration(
                    // prefix: Icon(Icons.email, color: Colors.white),
                    prefixIcon: Icon(Icons.phone, color: AppColors.themColor),
                  ),
                ),
                SizedBox(height: 30),
                GetBuilder<LoginController>(
                  builder: (contrller) {
                    return TextFormField(
                      style: TextStyle(color: AppColors.themColor),
                      controller: _passwordTEController,
                      obscureText: !contrller.isPassVisibale,
                      cursorColor: AppColors.themColor,
                      decoration: InputDecoration(
                        suffix: GestureDetector(
                          onTap: () => contrller.onTapChangeVisibility(),
                          child: Icon(
                            contrller.isPassVisibale
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: AppColors.themColor,
                          ),
                        ),
                        prefixIcon: Icon(
                          Icons.password,
                          color: AppColors.themColor,
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(height: 40.h),
              ],
            ),
          ),
          SizedBox(height: 30.h),
          Padding(
            padding: EdgeInsets.all(10),
            child: SizedBox(
              height: 45,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomeScreen()),
                ),
                child: Text('Login', style: TextStyle(fontSize: 20)),
              ),
            ),
          ),
          SizedBox(height: 20.h),
          RichText(
            text: TextSpan(
              style: TextStyle(color: Colors.black),
              children: [
                TextSpan(text: 'Have a question? '),
                TextSpan(
                  text: 'Contact us',
                  style: TextStyle(
                    color: AppColors.themColor,
                    fontWeight: FontWeight.bold,
                  ),
                  recognizer: TapGestureRecognizer()..onTap = () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _mobileTEController.dispose();
    _passwordTEController.dispose();
    super.dispose();
  }
}

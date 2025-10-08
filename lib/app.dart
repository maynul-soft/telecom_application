import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/route_manager.dart';
import 'package:telecom_project/core/controller_binder/controller_binder.dart';
import 'package:telecom_project/core/theme/app_Theme.dart';
import 'package:telecom_project/features/auth/screens/login_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 800),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return GetMaterialApp(
          initialBinding: ControllerBinder(),
          debugShowCheckedModeBanner: false,
          title: 'Telecom',
          theme: AppTheme.themeData,
          home: LoginScreen(),
        );
      },
    );
  }
}

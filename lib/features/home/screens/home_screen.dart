import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:telecom_project/core/color/app_colors.dart';
import 'package:telecom_project/features/home/home_screen_controller.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Get.find<HomeScreenController>().checkPermission();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GetBuilder<HomeScreenController>(
            builder: (controller) {
              return GestureDetector(
                onTap: () {
                  showPermissionStatus(context);
                },
                child: Center(
                  child: Container(
                    height: 200.h,
                    width: 200.h,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: -50.h,
                          blurRadius: 35.r,
                          offset: const Offset(0, 90),
                        ),
                      ],
                      color: controller.connectivityStatus
                          ? Colors.green
                          : Colors.red,
                      borderRadius: BorderRadius.circular(100.r),
                      border: Border.all(
                        width: 20.w,
                        color: AppColors.themColor,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        controller.connectivityStatus ? 'Active' : 'Inactive',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          SizedBox(height: 30),
          Text(
            'Tap to active',
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Future showPermissionStatus(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      builder: (_) {
        final controller = Get.find<HomeScreenController>();
        return Container(
          margin: EdgeInsets.all(10),
          width: double.infinity,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 20),
              Text(
                'All Permission',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              permissionCard(
                controller.incomingMessagePermission,
                title: 'Incoming message status',
              ),
              permissionCard(
                controller.contactPermission,
                title: 'Contact Permission',
              ),
            ],
          ),
        );
      },
    );
  }

  Widget permissionCard(controller, {required String title}) {
    return Card(
      child: SizedBox(
        height: 60,
        child: ListTile(
          title: Text(title),
          trailing: Text(
            controller ? 'Active' : 'inActive',
            style: TextStyle(
              color: controller ? AppColors.themColor : Colors.red,
            ),
          ),
        ),
      ),
    );
  }
}

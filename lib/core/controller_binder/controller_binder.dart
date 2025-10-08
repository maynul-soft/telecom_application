import 'package:get/instance_manager.dart';
import 'package:telecom_project/features/auth/controller/login_controller.dart';
import 'package:telecom_project/features/home/hoem_screen_controller.dart';

class ControllerBinder extends Bindings {
  @override
  void dependencies() {
    Get.put(LoginController());
    Get.put(HoemScreenController());
  }
}

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:logger/web.dart';
import 'package:telecom_project/main.dart';
import 'package:telephony_fix/telephony.dart';

class HoemScreenController extends GetxController {
  bool connectivityStatus = true;
  bool incomingMessagePermission = false;
  bool contactPermission = false;
  final Telephony telephony = Telephony.instance;

  checkPermission() async {
    bool? hasMsgPermission = await telephony.requestSmsPermissions;

    if (hasMsgPermission != null && hasMsgPermission == true) {
      incomingMessagePermission = true;
      update();
      onNewMessage();

      debugPrint('having msgPermission: $incomingMessagePermission ');

      // var type = await telephony.phoneType;
      // var operator = await telephony.simOperator;
      // var name = await telephony.simOperatorName;
      // var state = await telephony.simState;
      // debugPrint('''
      //     Phone Type: $type
      //     ooperator Type: $operator
      //     operatoName name: $name
      //     state Type: $state
      //   ''');
    } else {
      bool? reqPermission = await telephony.requestPhoneAndSmsPermissions;
      if (reqPermission != null && reqPermission == true) {
        incomingMessagePermission = true;
        onNewMessage();
        update();
        debugPrint('after requesting permission: $incomingMessagePermission ');
      }
    }
  }

  onNewMessage() {
    telephony.listenIncomingSms(
      onNewMessage: (neMessage) {
        Logger().i(neMessage);
      },
      onBackgroundMessage: backgrounMessageHandler,
    );
  }
}

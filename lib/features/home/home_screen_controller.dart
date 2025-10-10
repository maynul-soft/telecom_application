import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:telecom_project/features/home/models/message_model.dart';
import 'package:telecom_project/main.dart';
import 'package:telephony_fix/telephony.dart';

class HomeScreenController extends GetxController {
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
      onNewMessage: (newMessage) {
        if (newMessage.body != null && newMessage.body!.contains('Cash In')) {
          MessageModel convertedMessage = convertCashInMessage(
            newMessage.body!,
          );
          Logger().i(convertedMessage.toJson);
        } else {
          Logger().e('failed to load ${newMessage.body}');
        }
      },
      onBackgroundMessage: backgroundMessageHandler,
    );
  }

  convertCashInMessage(String message) {
    final amountMatch = RegExp(
      r'Cash In Tk ([\d,]+\.\d{2})',
    ).firstMatch(message);
    final amount = amountMatch?.group(1)?.replaceAll(',', '') ?? '0.0';

    final fromMatch = RegExp(r'from (\d+)').firstMatch(message);
    final fromNumber = fromMatch?.group(1) ?? 'N/A';

    final trxIdMatch = RegExp(r'TrxID (\w+)').firstMatch(message);
    final transactionId = trxIdMatch?.group(1) ?? 'N/A';

    final dateTimeMatch = RegExp(
      r'at (\d{2}/\d{2}/\d{4}) (\d{2}:\d{2})',
    ).firstMatch(message);
    final date = dateTimeMatch?.group(1) ?? 'N/A';
    final time = dateTimeMatch?.group(2) ?? 'N/A';

    if (amount == '0.0' || transactionId == 'N/A') {
      return null;
    }

    return MessageModel(
      type: 'Cash In',
      amount: double.parse(amount).toString(),
      fromTo: fromNumber,
      trxId: transactionId,
      date: date,
      time: time,
    );
  }
}

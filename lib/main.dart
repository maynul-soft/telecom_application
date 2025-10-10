import 'package:flutter/cupertino.dart';
import 'package:logger/logger.dart';
import 'package:telecom_project/features/home/models/message_model.dart';
import 'app.dart';
import 'package:telephony_fix/telephony.dart';

@pragma('vm:entry-point')
void backgroundMessageHandler(SmsMessage message) async {
  if (message.body != null && message.body!.toLowerCase().contains('cash in')) {
    MessageModel convertedMessage = convertCashInMessage(message.body!);
    Logger().i(convertedMessage.toJson);
  }
}

convertCashInMessage(String message) {
  final amountMatch = RegExp(r'Cash In Tk ([\d,]+\.\d{2})').firstMatch(message);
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

void main() {
  runApp(const MyApp());
}

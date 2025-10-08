import 'package:flutter/cupertino.dart';
import 'package:logger/web.dart';
import 'app.dart';
import 'package:telephony_fix/telephony.dart';

@pragma('vm:entry-point')
backgrounMessageHandler(SmsMessage message) async {
  Logger().i(message);
}

void main() {
  runApp(const MyApp());
}

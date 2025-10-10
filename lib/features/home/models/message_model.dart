class MessageModel {
  final String type;
  final String amount;
  final String trxId;
  final String fromTo;
  final String date;
  final String time;

  MessageModel({
    required this.type,
    required this.amount,
    required this.trxId,
    required this.fromTo,
    required this.date,
    required this.time,
  });

  toJson() {
    return {
      'type': type,
      'amount': amount,
      'trxId': trxId,
      'from': fromTo,
      'date': date,
      'time': time,
    };
  }
}

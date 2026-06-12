class PaymentModel {

  final String id;
  final double amount;
  final String method;
  final String createdAt;

  PaymentModel({
    required this.id,
    required this.amount,
    required this.method,
    required this.createdAt,
  });

  factory PaymentModel.fromJson(
      Map<String, dynamic> json) {

    return PaymentModel(

      id: json['_id'] ?? '',

      amount:
      (json['amount'] ?? 0).toDouble(),

      method: json['method'] ?? '',

      createdAt:
      json['date'] ?? '',

    );
  }
}
class PlanModel {

  final String id;
  final String name;
  final double price;
  final int duration;

  final List<dynamic> features;

  PlanModel({

    required this.id,
    required this.name,
    required this.price,
    required this.duration,
    required this.features,
  });

  factory PlanModel.fromJson(
      Map<String, dynamic> json) {

    return PlanModel(

      id: json['_id'],

      name: json['name'] ?? '',

      price:
      (json['price'] ?? 0).toDouble(),

      duration: json['duration'] ?? 0,

      features:
      json['features'] ?? [],
    );
  }
}
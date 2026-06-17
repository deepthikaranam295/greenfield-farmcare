class FarmModel {
  final String id;
  final String customerId;
  final String name;
  final String village;
  final String mandal;
  final String district;
  final double sizeAcres;
  final double? gpsLat;
  final double? gpsLng;
  final String status;
  final String subscriptionPlan;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const FarmModel({
    required this.id,
    required this.customerId,
    required this.name,
    required this.village,
    required this.mandal,
    required this.district,
    required this.sizeAcres,
    this.gpsLat,
    this.gpsLng,
    required this.status,
    required this.subscriptionPlan,
    this.createdAt,
    this.updatedAt,
  });

  factory FarmModel.fromJson(Map<String, dynamic> json) => FarmModel(
        id: json['id'] ?? '',
        customerId: json['customerId'] ?? '',
        name: json['name'] ?? '',
        village: json['village'] ?? '',
        mandal: json['mandal'] ?? '',
        district: json['district'] ?? 'Anantapur',
        sizeAcres: (json['sizeAcres'] ?? 0).toDouble(),
        gpsLat: json['gpsLat']?.toDouble(),
        gpsLng: json['gpsLng']?.toDouble(),
        status: json['status'] ?? 'ACTIVE',
        subscriptionPlan: json['subscriptionPlan'] ?? 'NONE',
        createdAt: json['createdAt'] != null
            ? DateTime.tryParse(json['createdAt'])
            : null,
        updatedAt: json['updatedAt'] != null
            ? DateTime.tryParse(json['updatedAt'])
            : null,
      );

  Map<String, dynamic> toJson() => {
        'customerId': customerId,
        'name': name,
        'village': village,
        'mandal': mandal,
        'district': district,
        'sizeAcres': sizeAcres,
        'gpsLat': gpsLat,
        'gpsLng': gpsLng,
        'status': status,
        'subscriptionPlan': subscriptionPlan,
      };

  String get location => '$village, $mandal, $district';
}

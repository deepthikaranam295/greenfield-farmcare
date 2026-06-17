class FarmCameraModel {
  final String id;
  final String farmId;
  final String cameraName;
  final String location;
  final String? rtspUrl;
  final String? hlsStreamUrl;
  final bool isActive;
  final String? lastSnapshot;
  final DateTime? createdAt;

  const FarmCameraModel({
    required this.id,
    required this.farmId,
    required this.cameraName,
    required this.location,
    this.rtspUrl,
    this.hlsStreamUrl,
    required this.isActive,
    this.lastSnapshot,
    this.createdAt,
  });

  factory FarmCameraModel.fromJson(Map<String, dynamic> json) =>
      FarmCameraModel(
        id: json['id'] ?? '',
        farmId: json['farmId'] ?? '',
        cameraName: json['cameraName'] ?? '',
        location: json['location'] ?? '',
        rtspUrl: json['rtspUrl'],
        hlsStreamUrl: json['hlsStreamUrl'],
        isActive: json['isActive'] ?? true,
        lastSnapshot: json['lastSnapshot'],
        createdAt: json['createdAt'] != null
            ? DateTime.tryParse(json['createdAt'])
            : null,
      );

  Map<String, dynamic> toJson() => {
        'farmId': farmId,
        'cameraName': cameraName,
        'location': location,
        'rtspUrl': rtspUrl,
        'hlsStreamUrl': hlsStreamUrl,
        'isActive': isActive,
      };
}

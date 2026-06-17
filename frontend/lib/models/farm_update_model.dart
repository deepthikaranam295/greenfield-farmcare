class FarmUpdateModel {
  final String id;
  final String farmId;
  final String submittedBy;
  final DateTime visitDate;
  // Backend uses LocalTime — serializes as "09:30:00"
  final String? arrivalTime;
  final String? departureTime;
  final String workDone;
  final String status;
  final String? issuesFound;
  final bool nextVisitNeeded;
  final List<String> photoUrls;
  final DateTime? createdAt;

  const FarmUpdateModel({
    required this.id,
    required this.farmId,
    required this.submittedBy,
    required this.visitDate,
    this.arrivalTime,
    this.departureTime,
    required this.workDone,
    required this.status,
    this.issuesFound,
    required this.nextVisitNeeded,
    required this.photoUrls,
    this.createdAt,
  });

  factory FarmUpdateModel.fromJson(Map<String, dynamic> json) =>
      FarmUpdateModel(
        id: json['id'] ?? '',
        farmId: json['farmId'] ?? '',
        submittedBy: json['submittedBy'] ?? '',
        // LocalDate serializes as "2026-06-15" — parseable by DateTime
        visitDate:
            DateTime.tryParse(json['visitDate'] ?? '') ?? DateTime.now(),
        arrivalTime: json['arrivalTime']?.toString(),
        departureTime: json['departureTime']?.toString(),
        workDone: json['workDone'] ?? '',
        status: json['status'] ?? 'IN_PROGRESS',
        issuesFound: json['issuesFound'],
        nextVisitNeeded: json['nextVisitNeeded'] ?? false,
        photoUrls: List<String>.from(json['photoUrls'] ?? []),
        createdAt: json['createdAt'] != null
            ? DateTime.tryParse(json['createdAt'].toString())
            : null,
      );

  Map<String, dynamic> toJson() => {
        'farmId': farmId,
        // LocalDate expects "yyyy-MM-dd"
        'visitDate':
            '${visitDate.year}-${visitDate.month.toString().padLeft(2, '0')}-${visitDate.day.toString().padLeft(2, '0')}',
        if (arrivalTime != null) 'arrivalTime': arrivalTime,
        if (departureTime != null) 'departureTime': departureTime,
        'workDone': workDone,
        'status': status,
        if (issuesFound != null && issuesFound!.isNotEmpty)
          'issuesFound': issuesFound,
        'nextVisitNeeded': nextVisitNeeded,
      };
}

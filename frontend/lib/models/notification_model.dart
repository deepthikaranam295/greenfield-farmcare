class NotificationModel {
  final String id;
  final String recipientId;
  final String channel;
  final String messageType;
  final String messageBody;
  final String status;
  final DateTime? sentAt;

  const NotificationModel({
    required this.id,
    required this.recipientId,
    required this.channel,
    required this.messageType,
    required this.messageBody,
    required this.status,
    this.sentAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      NotificationModel(
        id: json['id'] ?? '',
        recipientId: json['recipientId'] ?? '',
        channel: json['channel'] ?? '',
        messageType: json['messageType'] ?? '',
        messageBody: json['messageBody'] ?? '',
        status: json['status'] ?? '',
        sentAt:
            json['sentAt'] != null ? DateTime.tryParse(json['sentAt']) : null,
      );

  String get channelIcon {
    switch (channel) {
      case 'WHATSAPP':
        return '📱';
      case 'EMAIL':
        return '📧';
      case 'PUSH':
        return '🔔';
      default:
        return '📩';
    }
  }
}

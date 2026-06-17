import 'package:flutter/material.dart';

class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final config = _getConfig(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: config.$2.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: config.$2.withOpacity(0.4)),
      ),
      child: Text(
        status.replaceAll('_', ' '),
        style: TextStyle(
          color: config.$2,
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
        ),
      ),
    );
  }

  (IconData, Color) _getConfig(String status) {
    switch (status.toUpperCase()) {
      case 'ACTIVE':
        return (Icons.check_circle, const Color(0xFF2E7D32));
      case 'INACTIVE':
        return (Icons.cancel, const Color(0xFF757575));
      case 'SETUP':
        return (Icons.settings, const Color(0xFF0277BD));
      case 'COMPLETED':
        return (Icons.task_alt, const Color(0xFF2E7D32));
      case 'IN_PROGRESS':
        return (Icons.hourglass_empty, const Color(0xFFF57F17));
      case 'ISSUE_FOUND':
        return (Icons.warning_amber, const Color(0xFFD32F2F));
      case 'SENT':
        return (Icons.send, const Color(0xFF1565C0));
      case 'DELIVERED':
        return (Icons.done_all, const Color(0xFF2E7D32));
      case 'FAILED':
        return (Icons.error, const Color(0xFFD32F2F));
      default:
        return (Icons.help_outline, const Color(0xFF616161));
    }
  }
}

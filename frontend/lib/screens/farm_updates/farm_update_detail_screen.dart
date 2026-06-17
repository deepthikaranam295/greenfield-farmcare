import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/widgets/status_badge.dart';
import '../../models/farm_update_model.dart';

class FarmUpdateDetailScreen extends StatelessWidget {
  final FarmUpdateModel update;
  const FarmUpdateDetailScreen({super.key, required this.update});

  @override
  Widget build(BuildContext context) {
    final u = update;
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: Text('Update - ${DateFormatter.formatDate(u.visitDate)}'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(u),
            const SizedBox(height: 16),
            _buildDetailsCard(u),
            if (u.issuesFound != null && u.issuesFound!.isNotEmpty) ...[
              const SizedBox(height: 16),
              _buildIssuesCard(u),
            ],
            if (u.photoUrls.isNotEmpty) ...[
              const SizedBox(height: 16),
              _buildPhotosCard(context, u),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(FarmUpdateModel u) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 28,
              backgroundColor: AppTheme.backgroundLight,
              child: Icon(Icons.assignment_turned_in,
                  color: AppTheme.primaryGreen, size: 30),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    DateFormatter.formatDate(u.visitDate),
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 17),
                  ),
                  const SizedBox(height: 4),
                  StatusBadge(status: u.status),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailsCard(FarmUpdateModel u) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Visit Details',
              style:
                  TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
            ),
            const Divider(height: 20),
            if (u.arrivalTime != null)
              _Row(Icons.login, 'Arrival', u.arrivalTime!),
            if (u.departureTime != null)
              _Row(Icons.logout, 'Departure', u.departureTime!),
            _Row(Icons.event, 'Next Visit', u.nextVisitNeeded ? 'Yes' : 'No'),
            const SizedBox(height: 12),
            const Text(
              'Work Done',
              style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textSecondary,
                  fontSize: 13),
            ),
            const SizedBox(height: 6),
            Text(u.workDone),
          ],
        ),
      ),
    );
  }

  Widget _buildIssuesCard(FarmUpdateModel u) {
    return Card(
      color: AppTheme.errorRed.withOpacity(0.05),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.warning_amber,
                    color: AppTheme.errorRed, size: 20),
                SizedBox(width: 8),
                Text(
                  'Issues Found',
                  style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: AppTheme.errorRed),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(u.issuesFound ?? ''),
          ],
        ),
      ),
    );
  }

  Widget _buildPhotosCard(BuildContext context, FarmUpdateModel u) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Photos (${u.photoUrls.length})',
              style: const TextStyle(
                  fontWeight: FontWeight.w700, fontSize: 16),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: u.photoUrls.length,
              itemBuilder: (_, i) => GestureDetector(
                onTap: () => _showPhoto(context, u.photoUrls[i]),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: CachedNetworkImage(
                    imageUrl: u.photoUrls[i],
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      color: Colors.grey[200],
                      child: const Icon(Icons.image,
                          color: Colors.grey),
                    ),
                    errorWidget: (_, __, ___) => Container(
                      color: Colors.grey[200],
                      child: const Icon(Icons.broken_image,
                          color: Colors.grey),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPhoto(BuildContext context, String url) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        child: CachedNetworkImage(imageUrl: url, fit: BoxFit.contain),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _Row(this.icon, this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppTheme.primaryGreen),
          const SizedBox(width: 8),
          SizedBox(
              width: 80,
              child: Text(label,
                  style: const TextStyle(
                      color: AppTheme.textSecondary, fontSize: 13))),
          Text(value,
              style: const TextStyle(
                  fontWeight: FontWeight.w600, fontSize: 13)),
        ],
      ),
    );
  }
}

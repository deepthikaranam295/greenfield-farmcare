import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/widgets/status_badge.dart';
import '../../models/farm_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/farm_provider.dart';
import '../farm_updates/farm_updates_screen.dart';
import '../cameras/cameras_screen.dart';

class FarmDetailScreen extends StatelessWidget {
  final FarmModel farm;
  const FarmDetailScreen({super.key, required this.farm});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: CustomScrollView(
        slivers: [
          _buildAppBar(context, auth),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoCard(),
                  const SizedBox(height: 16),
                  if (farm.gpsLat != null) ...[
                    _buildGpsCard(),
                    const SizedBox(height: 16),
                  ],
                  _buildActionsCard(context, auth),
                  const SizedBox(height: 16),
                  if (auth.isAdmin) _buildStatusCard(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  SliverAppBar _buildAppBar(BuildContext context, AuthProvider auth) {
    return SliverAppBar(
      expandedHeight: 180,
      floating: false,
      pinned: true,
      backgroundColor: AppTheme.primaryGreen,
      foregroundColor: Colors.white,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          farm.name,
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppTheme.darkGreen, AppTheme.primaryGreen],
            ),
          ),
          child: const Center(
            child: Icon(Icons.agriculture, size: 80, color: Colors.white24),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Farm Details',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                StatusBadge(status: farm.status),
              ],
            ),
            const Divider(height: 20),
            _DetailRow(Icons.location_on, 'Location', farm.location),
            _DetailRow(Icons.straighten, 'Size', '${farm.sizeAcres} acres'),
            _DetailRow(Icons.workspace_premium, 'Plan',
                farm.subscriptionPlan.replaceAll('_', ' ')),
            _DetailRow(Icons.calendar_today, 'Created',
                DateFormatter.formatDate(farm.createdAt)),
          ],
        ),
      ),
    );
  }

  Widget _buildGpsCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'GPS Location',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
            ),
            const Divider(height: 20),
            Row(
              children: [
                const Icon(Icons.my_location, color: AppTheme.primaryGreen),
                const SizedBox(width: 12),
                Text(
                  'Lat: ${farm.gpsLat?.toStringAsFixed(6)}\nLng: ${farm.gpsLng?.toStringAsFixed(6)}',
                  style: const TextStyle(fontFamily: 'monospace'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionsCard(BuildContext context, AuthProvider auth) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(left: 4, bottom: 12),
              child: Text(
                'Actions',
                style:
                    TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
            ),
            ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFE3F2FD),
                child: Icon(Icons.assignment, color: Color(0xFF1565C0)),
              ),
              title: const Text('Farm Updates'),
              subtitle: const Text('View field reports & photos'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FarmUpdatesScreen(farmId: farm.id),
                ),
              ),
            ),
            ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFEDE7F6),
                child: Icon(Icons.videocam, color: Color(0xFF6A1B9A)),
              ),
              title: const Text('CCTV Cameras'),
              subtitle: const Text('Live streams & snapshots'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CamerasScreen(farmId: farm.id),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Update Status',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: ['ACTIVE', 'SETUP', 'INACTIVE']
                  .map((s) => ActionChip(
                        label: Text(s),
                        backgroundColor: s == farm.status
                            ? AppTheme.primaryGreen
                            : null,
                        labelStyle: TextStyle(
                          color: s == farm.status
                              ? Colors.white
                              : AppTheme.textPrimary,
                          fontWeight: s == farm.status
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                        onPressed: s == farm.status
                            ? null
                            : () async {
                                final success = await context
                                    .read<FarmProvider>()
                                    .updateFarmStatus(farm.id, s);
                                if (success && context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Status updated to $s'),
                                      backgroundColor: AppTheme.primaryGreen,
                                    ),
                                  );
                                  Navigator.pop(context);
                                }
                              },
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _DetailRow(this.icon, this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppTheme.primaryGreen),
          const SizedBox(width: 10),
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: const TextStyle(
                  color: AppTheme.textSecondary, fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                  fontWeight: FontWeight.w600, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

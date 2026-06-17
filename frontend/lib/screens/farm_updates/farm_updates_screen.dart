import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/widgets/loading_widget.dart';
import '../../core/widgets/status_badge.dart';
import '../../models/farm_update_model.dart';
import '../../services/farm_update_service.dart';
import 'farm_update_detail_screen.dart';
import 'add_farm_update_screen.dart';

class FarmUpdatesScreen extends StatefulWidget {
  final String? farmId;
  const FarmUpdatesScreen({super.key, this.farmId});

  @override
  State<FarmUpdatesScreen> createState() => _FarmUpdatesScreenState();
}

class _FarmUpdatesScreenState extends State<FarmUpdatesScreen> {
  List<FarmUpdateModel> _updates = [];
  bool _isLoading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    if (widget.farmId != null) _load();
  }

  Future<void> _load() async {
    if (widget.farmId == null) return;
    setState(() {
      _isLoading = true;
      _error = null;
    });
    final res =
        await FarmUpdateService.getUpdatesByFarm(widget.farmId!);
    setState(() {
      _isLoading = false;
      if (res.success && res.data != null) {
        _updates = res.data!;
      } else {
        _error = res.message;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: Text(widget.farmId != null ? 'Farm Updates' : 'All Updates'),
        actions: [
          if (widget.farmId != null)
            IconButton(
              icon: const Icon(Icons.refresh, color: Colors.white),
              onPressed: _load,
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AddFarmUpdateScreen(farmId: widget.farmId),
          ),
        ).then((_) => _load()),
        icon: const Icon(Icons.add),
        label: const Text('Add Update'),
      ),
      body: widget.farmId == null
          ? const Center(
              child: Text(
                'Select a farm to view updates',
                style: TextStyle(color: AppTheme.textSecondary),
              ),
            )
          : _isLoading
              ? const LoadingWidget()
              : _error != null
                  ? ErrorState(message: _error!, onRetry: _load)
                  : _updates.isEmpty
                      ? const EmptyState(
                          message: 'No updates yet for this farm',
                          icon: Icons.assignment,
                        )
                      : RefreshIndicator(
                          color: AppTheme.primaryGreen,
                          onRefresh: _load,
                          child: ListView.builder(
                            padding: const EdgeInsets.all(16),
                            itemCount: _updates.length,
                            itemBuilder: (_, i) =>
                                _UpdateCard(update: _updates[i]),
                          ),
                        ),
    );
  }
}

class _UpdateCard extends StatelessWidget {
  final FarmUpdateModel update;
  const _UpdateCard({required this.update});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => FarmUpdateDetailScreen(update: update),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    DateFormatter.formatDate(update.visitDate),
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                  StatusBadge(status: update.status),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                update.workDone,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 13,
                ),
              ),
              if (update.issuesFound != null &&
                  update.issuesFound!.isNotEmpty) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppTheme.errorRed.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.warning_amber,
                          size: 14, color: AppTheme.errorRed),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          update.issuesFound!,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.errorRed,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 10),
              Row(
                children: [
                  if (update.photoUrls.isNotEmpty) ...[
                    const Icon(Icons.photo, size: 14, color: AppTheme.textSecondary),
                    const SizedBox(width: 4),
                    Text(
                      '${update.photoUrls.length} photos',
                      style: const TextStyle(
                          fontSize: 12, color: AppTheme.textSecondary),
                    ),
                    const SizedBox(width: 12),
                  ],
                  if (update.nextVisitNeeded) ...[
                    const Icon(Icons.event, size: 14, color: AppTheme.accentAmber),
                    const SizedBox(width: 4),
                    const Text(
                      'Next visit needed',
                      style: TextStyle(
                          fontSize: 12, color: AppTheme.accentAmber),
                    ),
                  ],
                  const Spacer(),
                  const Icon(Icons.chevron_right,
                      color: AppTheme.textSecondary),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

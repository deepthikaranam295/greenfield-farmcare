import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/loading_widget.dart';
import '../../models/farm_camera_model.dart';
import '../../services/camera_service.dart';
import 'camera_view_screen.dart';

class CamerasScreen extends StatefulWidget {
  final String? farmId;
  const CamerasScreen({super.key, this.farmId});

  @override
  State<CamerasScreen> createState() => _CamerasScreenState();
}

class _CamerasScreenState extends State<CamerasScreen> {
  List<FarmCameraModel> _cameras = [];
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
    final res = await CameraService.getCamerasByFarm(widget.farmId!);
    setState(() {
      _isLoading = false;
      if (res.success && res.data != null) {
        _cameras = res.data!;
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
        title: const Text('Farm Cameras'),
        actions: [
          if (widget.farmId != null)
            IconButton(
              icon: const Icon(Icons.refresh, color: Colors.white),
              onPressed: _load,
            ),
        ],
      ),
      body: widget.farmId == null
          ? const Center(
              child: Text(
                'Select a farm to view cameras',
                style: TextStyle(color: AppTheme.textSecondary),
              ),
            )
          : _isLoading
              ? const LoadingWidget()
              : _error != null
                  ? ErrorState(message: _error!, onRetry: _load)
                  : _cameras.isEmpty
                      ? const EmptyState(
                          message: 'No cameras configured for this farm',
                          icon: Icons.videocam_off,
                        )
                      : RefreshIndicator(
                          color: AppTheme.primaryGreen,
                          onRefresh: _load,
                          child: GridView.builder(
                            padding: const EdgeInsets.all(16),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 0.85,
                            ),
                            itemCount: _cameras.length,
                            itemBuilder: (_, i) =>
                                _CameraCard(camera: _cameras[i]),
                          ),
                        ),
    );
  }
}

class _CameraCard extends StatelessWidget {
  final FarmCameraModel camera;
  const _CameraCard({required this.camera});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: camera.hlsStreamUrl != null
            ? () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CameraViewScreen(camera: camera),
                  ),
                )
            : null,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(12)),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(
                      color: const Color(0xFF1A1A2E),
                      child: camera.lastSnapshot != null
                          ? Image.network(
                              camera.lastSnapshot!,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  _cameraPlaceholder(),
                            )
                          : _cameraPlaceholder(),
                    ),
                    if (!camera.isActive)
                      Container(
                        color: Colors.black54,
                        child: const Center(
                          child: Text(
                            'OFFLINE',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    if (camera.isActive && camera.hlsStreamUrl != null)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.circle,
                                  color: Colors.white, size: 8),
                              SizedBox(width: 4),
                              Text('LIVE',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700)),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    camera.cameraName,
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 13),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    camera.location,
                    style: const TextStyle(
                        fontSize: 11, color: AppTheme.textSecondary),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _cameraPlaceholder() {
    return const Center(
      child: Icon(Icons.videocam, color: Colors.white24, size: 48),
    );
  }
}

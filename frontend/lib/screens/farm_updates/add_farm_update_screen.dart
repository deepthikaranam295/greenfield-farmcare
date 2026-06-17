import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/custom_button.dart';
import '../../models/farm_update_model.dart';
import '../../services/farm_update_service.dart';

class AddFarmUpdateScreen extends StatefulWidget {
  final String? farmId;
  const AddFarmUpdateScreen({super.key, this.farmId});

  @override
  State<AddFarmUpdateScreen> createState() => _AddFarmUpdateScreenState();
}

class _AddFarmUpdateScreenState extends State<AddFarmUpdateScreen> {
  final _formKey = GlobalKey<FormState>();
  final _farmIdCtrl = TextEditingController();
  final _workDoneCtrl = TextEditingController();
  final _issuesCtrl = TextEditingController();
  final _arrivalCtrl = TextEditingController();
  final _departureCtrl = TextEditingController();
  DateTime _visitDate = DateTime.now();
  String _status = 'COMPLETED';
  bool _nextVisitNeeded = false;
  bool _isLoading = false;
  final List<File> _selectedPhotos = [];

  @override
  void initState() {
    super.initState();
    if (widget.farmId != null) _farmIdCtrl.text = widget.farmId!;
  }

  @override
  void dispose() {
    for (final c in [
      _farmIdCtrl, _workDoneCtrl, _issuesCtrl, _arrivalCtrl, _departureCtrl
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _visitDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme:
              const ColorScheme.light(primary: AppTheme.primaryGreen),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _visitDate = picked);
  }

  Future<void> _pickPhotos() async {
    final picker = ImagePicker();
    final images = await picker.pickMultiImage(imageQuality: 80);
    if (images.isNotEmpty) {
      setState(() {
        _selectedPhotos.addAll(images.map((x) => File(x.path)));
      });
    }
  }

  void _removePhoto(int index) =>
      setState(() => _selectedPhotos.removeAt(index));

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final update = FarmUpdateModel(
      id: '',
      farmId: _farmIdCtrl.text.trim(),
      submittedBy: '',
      visitDate: _visitDate,
      arrivalTime: _arrivalCtrl.text.trim().isEmpty
          ? null
          : _arrivalCtrl.text.trim(),
      departureTime: _departureCtrl.text.trim().isEmpty
          ? null
          : _departureCtrl.text.trim(),
      workDone: _workDoneCtrl.text.trim(),
      status: _status,
      issuesFound: _issuesCtrl.text.trim().isEmpty
          ? null
          : _issuesCtrl.text.trim(),
      nextVisitNeeded: _nextVisitNeeded,
      photoUrls: [],
    );

    final res = await FarmUpdateService.createUpdate(
      update,
      photos: _selectedPhotos,
    );
    setState(() => _isLoading = false);

    if (mounted) {
      if (res.success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Farm update submitted successfully!'),
            backgroundColor: AppTheme.primaryGreen,
          ),
        );
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed: ${res.message}'),
            backgroundColor: AppTheme.errorRed,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(title: const Text('Submit Farm Update')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _farmIdCtrl,
                        readOnly: widget.farmId != null,
                        decoration: const InputDecoration(
                          labelText: 'Farm ID',
                          prefixIcon: Icon(Icons.agriculture,
                              color: AppTheme.primaryGreen, size: 20),
                        ),
                        validator: (v) =>
                            v!.isEmpty ? 'Farm ID is required' : null,
                      ),
                      const SizedBox(height: 12),
                      InkWell(
                        onTap: _pickDate,
                        child: InputDecorator(
                          decoration: const InputDecoration(
                            labelText: 'Visit Date',
                            prefixIcon: Icon(Icons.calendar_today,
                                color: AppTheme.primaryGreen, size: 20),
                          ),
                          child: Text(
                            DateFormat('dd MMM yyyy').format(_visitDate),
                            style: const TextStyle(
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _arrivalCtrl,
                              decoration: const InputDecoration(
                                labelText: 'Arrival Time',
                                hintText: '09:00',
                                prefixIcon: Icon(Icons.login,
                                    color: AppTheme.primaryGreen, size: 20),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextFormField(
                              controller: _departureCtrl,
                              decoration: const InputDecoration(
                                labelText: 'Departure Time',
                                hintText: '17:00',
                                prefixIcon: Icon(Icons.logout,
                                    color: AppTheme.primaryGreen, size: 20),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _workDoneCtrl,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          labelText: 'Work Done',
                          alignLabelWithHint: true,
                          prefixIcon: Icon(Icons.task_alt,
                              color: AppTheme.primaryGreen, size: 20),
                        ),
                        validator: (v) => v!.isEmpty
                            ? 'Work done description is required'
                            : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _issuesCtrl,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'Issues Found (optional)',
                          alignLabelWithHint: true,
                          prefixIcon: Icon(Icons.warning_amber,
                              color: AppTheme.accentAmber, size: 20),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Status',
                          style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textSecondary)),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children:
                            ['COMPLETED', 'IN_PROGRESS', 'ISSUE_FOUND']
                                .map((s) => ChoiceChip(
                                      label: Text(s.replaceAll('_', ' ')),
                                      selected: _status == s,
                                      selectedColor: AppTheme.primaryGreen
                                          .withOpacity(0.2),
                                      onSelected: (_) =>
                                          setState(() => _status = s),
                                    ))
                                .toList(),
                      ),
                      const SizedBox(height: 12),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Next Visit Needed'),
                        subtitle: const Text('Schedule a follow-up visit'),
                        value: _nextVisitNeeded,
                        onChanged: (v) =>
                            setState(() => _nextVisitNeeded = v),
                        activeColor: AppTheme.primaryGreen,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _buildPhotoSection(),
              const SizedBox(height: 24),
              PrimaryButton(
                label: 'Submit Update',
                icon: Icons.send,
                isLoading: _isLoading,
                onPressed: _submit,
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPhotoSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Photos (${_selectedPhotos.length})',
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 15),
                ),
                TextButton.icon(
                  onPressed: _pickPhotos,
                  icon: const Icon(Icons.add_photo_alternate,
                      color: AppTheme.primaryGreen),
                  label: const Text('Add Photos',
                      style: TextStyle(color: AppTheme.primaryGreen)),
                ),
              ],
            ),
            if (_selectedPhotos.isNotEmpty) ...[
              const SizedBox(height: 8),
              SizedBox(
                height: 90,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _selectedPhotos.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) => Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.file(
                          _selectedPhotos[i],
                          width: 90,
                          height: 90,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        top: 2,
                        right: 2,
                        child: GestureDetector(
                          onTap: () => _removePhoto(i),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.black54,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.close,
                                color: Colors.white, size: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ] else
              const Text(
                'Tap "Add Photos" to attach farm photos',
                style: TextStyle(
                    color: AppTheme.textSecondary, fontSize: 12),
              ),
          ],
        ),
      ),
    );
  }
}

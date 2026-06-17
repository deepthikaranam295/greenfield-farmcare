import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/custom_button.dart';
import '../../models/farm_model.dart';
import '../../providers/farm_provider.dart';

class AddFarmScreen extends StatefulWidget {
  const AddFarmScreen({super.key});

  @override
  State<AddFarmScreen> createState() => _AddFarmScreenState();
}

class _AddFarmScreenState extends State<AddFarmScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _customerIdCtrl = TextEditingController();
  final _villageCtrl = TextEditingController();
  final _mandalCtrl = TextEditingController();
  final _districtCtrl = TextEditingController(text: 'Anantapur');
  final _sizeCtrl = TextEditingController();
  final _latCtrl = TextEditingController();
  final _lngCtrl = TextEditingController();
  String _subscriptionPlan = 'NONE';
  bool _isLoading = false;

  @override
  void dispose() {
    for (final c in [
      _nameCtrl, _customerIdCtrl, _villageCtrl, _mandalCtrl,
      _districtCtrl, _sizeCtrl, _latCtrl, _lngCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final farm = FarmModel(
      id: '',
      customerId: _customerIdCtrl.text.trim(),
      name: _nameCtrl.text.trim(),
      village: _villageCtrl.text.trim(),
      mandal: _mandalCtrl.text.trim(),
      district: _districtCtrl.text.trim(),
      sizeAcres: double.tryParse(_sizeCtrl.text) ?? 0,
      gpsLat: double.tryParse(_latCtrl.text),
      gpsLng: double.tryParse(_lngCtrl.text),
      status: 'SETUP',
      subscriptionPlan: _subscriptionPlan,
    );

    final success = await context.read<FarmProvider>().createFarm(farm);
    setState(() => _isLoading = false);

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Farm created successfully!'),
          backgroundColor: AppTheme.primaryGreen,
        ),
      );
      Navigator.pop(context);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to create farm'),
          backgroundColor: AppTheme.errorRed,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(title: const Text('Add New Farm')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SectionHeader('Farm Information'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _Field(
                        controller: _nameCtrl,
                        label: 'Farm Name',
                        icon: Icons.agriculture,
                        validator: (v) =>
                            v!.isEmpty ? 'Farm name is required' : null,
                      ),
                      const SizedBox(height: 12),
                      _Field(
                        controller: _customerIdCtrl,
                        label: 'Customer ID',
                        icon: Icons.person,
                        validator: (v) =>
                            v!.isEmpty ? 'Customer ID is required' : null,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _SectionHeader('Location'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _Field(
                        controller: _villageCtrl,
                        label: 'Village',
                        icon: Icons.location_city,
                        validator: (v) =>
                            v!.isEmpty ? 'Village is required' : null,
                      ),
                      const SizedBox(height: 12),
                      _Field(
                        controller: _mandalCtrl,
                        label: 'Mandal',
                        icon: Icons.map,
                        validator: (v) =>
                            v!.isEmpty ? 'Mandal is required' : null,
                      ),
                      const SizedBox(height: 12),
                      _Field(
                        controller: _districtCtrl,
                        label: 'District',
                        icon: Icons.place,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _SectionHeader('Farm Specs'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _Field(
                        controller: _sizeCtrl,
                        label: 'Size (acres)',
                        icon: Icons.straighten,
                        keyboardType: TextInputType.number,
                        validator: (v) {
                          if (v!.isEmpty) return 'Size is required';
                          if (double.tryParse(v) == null) return 'Enter valid number';
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _Field(
                              controller: _latCtrl,
                              label: 'GPS Latitude',
                              icon: Icons.gps_fixed,
                              keyboardType: TextInputType.number,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _Field(
                              controller: _lngCtrl,
                              label: 'GPS Longitude',
                              icon: Icons.gps_fixed,
                              keyboardType: TextInputType.number,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _SectionHeader('Subscription Plan'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: DropdownButtonFormField<String>(
                    value: _subscriptionPlan,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      prefixIcon: Icon(Icons.workspace_premium,
                          color: AppTheme.primaryGreen),
                    ),
                    items: ['NONE', 'FARM_READY', 'FARM_WATCH', 'FULL_MANAGER']
                        .map((p) => DropdownMenuItem(
                              value: p,
                              child: Text(p.replaceAll('_', ' ')),
                            ))
                        .toList(),
                    onChanged: (v) => setState(() => _subscriptionPlan = v!),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                label: 'Create Farm',
                icon: Icons.check,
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
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: AppTheme.textSecondary,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;

  const _Field({
    required this.controller,
    required this.label,
    required this.icon,
    this.validator,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AppTheme.primaryGreen, size: 20),
      ),
    );
  }
}

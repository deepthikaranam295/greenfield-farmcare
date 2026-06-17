import 'package:flutter/material.dart';
import '../models/farm_model.dart';
import '../services/farm_service.dart';

class FarmProvider extends ChangeNotifier {
  List<FarmModel> _farms = [];
  bool _isLoading = false;
  String? _error;

  List<FarmModel> get farms => _farms;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadFarms({bool myFarmsOnly = false}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final res = myFarmsOnly
        ? await FarmService.getMyFarms()
        : await FarmService.getFarms();

    if (res.success && res.data != null) {
      _farms = res.data!;
    } else {
      _error = res.message;
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> createFarm(FarmModel farm) async {
    final res = await FarmService.createFarm(farm);
    if (res.success && res.data != null) {
      _farms.insert(0, res.data!);
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<bool> updateFarmStatus(String id, String status) async {
    final res = await FarmService.updateFarmStatus(id, status);
    if (res.success && res.data != null) {
      final idx = _farms.indexWhere((f) => f.id == id);
      if (idx != -1) {
        _farms[idx] = res.data!;
        notifyListeners();
      }
      return true;
    }
    return false;
  }
}

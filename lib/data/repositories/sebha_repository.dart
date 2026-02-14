import 'package:hive/hive.dart';
import '../models/sebha_preset.dart';
import '../../core/services/hive_service.dart';

class SebhaRepository {
  final HiveService _hiveService;

  SebhaRepository(this._hiveService);

  Box<SebhaPreset> get _box => _hiveService.sebhaBox;

  List<SebhaPreset> getPresets() {
    if (_box.isEmpty) {
      _seedDefaults();
    }
    return _box.values.toList();
  }

  void _seedDefaults() {
    for (final preset in SebhaPreset.defaults) {
      _box.add(preset);
    }
  }

  SebhaPreset getPreset(int index) {
    return _box.getAt(index)!;
  }

  Future<void> incrementCount(int index) async {
    final preset = _box.getAt(index)!;
    preset.currentCount++;
    preset.totalCount++;
    await preset.save();
  }

  Future<void> resetCount(int index) async {
    final preset = _box.getAt(index)!;
    preset.currentCount = 0;
    await preset.save();
  }

  Future<void> updateTarget(int index, int target) async {
    final preset = _box.getAt(index)!;
    preset.targetCount = target;
    await preset.save();
  }

  Future<void> addPreset(SebhaPreset preset) async {
    await _box.add(preset);
  }

  Future<void> deletePreset(int index) async {
    await _box.deleteAt(index);
  }

  Future<void> resetAll() async {
    await _box.clear();
    _seedDefaults();
  }

  int get totalLifetimeCount {
    int total = 0;
    for (int i = 0; i < _box.length; i++) {
      total += _box.getAt(i)!.totalCount;
    }
    return total;
  }
}

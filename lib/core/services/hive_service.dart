import 'package:hive_flutter/hive_flutter.dart';
import '../../data/models/sebha_preset.dart';

class HiveService {
  static const String sebhaBoxName = 'sebha_box';
  static const String settingsBoxName = 'settings_box';

  Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(SebhaPresetAdapter());
    await Hive.openBox<SebhaPreset>(sebhaBoxName);
    await Hive.openBox(settingsBoxName);
  }

  Box<SebhaPreset> get sebhaBox => Hive.box<SebhaPreset>(sebhaBoxName);
  Box get settingsBox => Hive.box(settingsBoxName);

  Future<void> clearAll() async {
    await sebhaBox.clear();
    await settingsBox.clear();
  }
}

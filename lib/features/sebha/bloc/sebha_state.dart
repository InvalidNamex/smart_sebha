import 'package:equatable/equatable.dart';
import '../../../data/models/sebha_preset.dart';

class SebhaState extends Equatable {
  final int currentCount;
  final int targetCount;
  final int activePresetIndex;
  final List<SebhaPreset> presets;
  final int totalLifetimeCount;
  final bool targetReached;

  const SebhaState({
    this.currentCount = 0,
    this.targetCount = 33,
    this.activePresetIndex = 0,
    this.presets = const [],
    this.totalLifetimeCount = 0,
    this.targetReached = false,
  });

  SebhaState copyWith({
    int? currentCount,
    int? targetCount,
    int? activePresetIndex,
    List<SebhaPreset>? presets,
    int? totalLifetimeCount,
    bool? targetReached,
  }) {
    return SebhaState(
      currentCount: currentCount ?? this.currentCount,
      targetCount: targetCount ?? this.targetCount,
      activePresetIndex: activePresetIndex ?? this.activePresetIndex,
      presets: presets ?? this.presets,
      totalLifetimeCount: totalLifetimeCount ?? this.totalLifetimeCount,
      targetReached: targetReached ?? this.targetReached,
    );
  }

  @override
  List<Object?> get props => [
    currentCount,
    targetCount,
    activePresetIndex,
    presets,
    totalLifetimeCount,
    targetReached,
  ];
}

import 'package:equatable/equatable.dart';

abstract class SebhaEvent extends Equatable {
  const SebhaEvent();

  @override
  List<Object?> get props => [];
}

class SebhaStarted extends SebhaEvent {}

class SebhaTapped extends SebhaEvent {}

class SebhaReset extends SebhaEvent {}

class SebhaPresetChanged extends SebhaEvent {
  final int presetIndex;

  const SebhaPresetChanged(this.presetIndex);

  @override
  List<Object?> get props => [presetIndex];
}

class SebhaTargetUpdated extends SebhaEvent {
  final int newTarget;

  const SebhaTargetUpdated(this.newTarget);

  @override
  List<Object?> get props => [newTarget];
}

class SebhaPresetAdded extends SebhaEvent {
  final String nameAr;
  final String nameEn;
  final int targetCount;

  const SebhaPresetAdded({
    required this.nameAr,
    required this.nameEn,
    required this.targetCount,
  });

  @override
  List<Object?> get props => [nameAr, nameEn, targetCount];
}

class SebhaPresetDeleted extends SebhaEvent {
  final int presetIndex;

  const SebhaPresetDeleted(this.presetIndex);

  @override
  List<Object?> get props => [presetIndex];
}

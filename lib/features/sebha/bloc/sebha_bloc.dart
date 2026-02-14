import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/sebha_preset.dart';
import '../../../data/repositories/sebha_repository.dart';
import 'sebha_event.dart';
import 'sebha_state.dart';

class SebhaBloc extends Bloc<SebhaEvent, SebhaState> {
  final SebhaRepository _repository;

  SebhaBloc(this._repository) : super(const SebhaState()) {
    on<SebhaStarted>(_onStarted);
    on<SebhaTapped>(_onTapped);
    on<SebhaReset>(_onReset);
    on<SebhaPresetChanged>(_onPresetChanged);
    on<SebhaTargetUpdated>(_onTargetUpdated);
    on<SebhaPresetAdded>(_onPresetAdded);
    on<SebhaPresetDeleted>(_onPresetDeleted);
  }

  void _onStarted(SebhaStarted event, Emitter<SebhaState> emit) {
    final presets = _repository.getPresets();
    if (presets.isEmpty) return;

    final active = presets[0];
    emit(
      state.copyWith(
        presets: presets,
        currentCount: active.currentCount,
        targetCount: active.targetCount,
        activePresetIndex: 0,
        totalLifetimeCount: _repository.totalLifetimeCount,
        targetReached: false,
      ),
    );
  }

  Future<void> _onTapped(SebhaTapped event, Emitter<SebhaState> emit) async {
    final index = state.activePresetIndex;
    await _repository.incrementCount(index);

    final preset = _repository.getPreset(index);
    final reached = preset.currentCount >= preset.targetCount;

    emit(
      state.copyWith(
        currentCount: preset.currentCount,
        totalLifetimeCount: _repository.totalLifetimeCount,
        targetReached: reached,
        presets: _repository.getPresets(),
      ),
    );
  }

  Future<void> _onReset(SebhaReset event, Emitter<SebhaState> emit) async {
    await _repository.resetCount(state.activePresetIndex);
    emit(
      state.copyWith(
        currentCount: 0,
        targetReached: false,
        presets: _repository.getPresets(),
      ),
    );
  }

  Future<void> _onPresetChanged(
    SebhaPresetChanged event,
    Emitter<SebhaState> emit,
  ) async {
    final preset = _repository.getPreset(event.presetIndex);
    emit(
      state.copyWith(
        activePresetIndex: event.presetIndex,
        currentCount: preset.currentCount,
        targetCount: preset.targetCount,
        targetReached: false,
        presets: _repository.getPresets(),
      ),
    );
  }

  Future<void> _onTargetUpdated(
    SebhaTargetUpdated event,
    Emitter<SebhaState> emit,
  ) async {
    await _repository.updateTarget(state.activePresetIndex, event.newTarget);
    emit(
      state.copyWith(
        targetCount: event.newTarget,
        targetReached: false,
        presets: _repository.getPresets(),
      ),
    );
  }

  Future<void> _onPresetAdded(
    SebhaPresetAdded event,
    Emitter<SebhaState> emit,
  ) async {
    await _repository.addPreset(
      SebhaPreset(
        nameAr: event.nameAr,
        nameEn: event.nameEn,
        targetCount: event.targetCount,
      ),
    );
    final presets = _repository.getPresets();
    final newIndex = presets.length - 1;
    final preset = _repository.getPreset(newIndex);
    emit(
      state.copyWith(
        presets: presets,
        activePresetIndex: newIndex,
        currentCount: preset.currentCount,
        targetCount: preset.targetCount,
        targetReached: false,
      ),
    );
  }

  Future<void> _onPresetDeleted(
    SebhaPresetDeleted event,
    Emitter<SebhaState> emit,
  ) async {
    await _repository.deletePreset(event.presetIndex);
    final presets = _repository.getPresets();
    if (presets.isEmpty) return;
    final newIndex = 0;
    final preset = _repository.getPreset(newIndex);
    emit(
      state.copyWith(
        presets: presets,
        activePresetIndex: newIndex,
        currentCount: preset.currentCount,
        targetCount: preset.targetCount,
        totalLifetimeCount: _repository.totalLifetimeCount,
        targetReached: false,
      ),
    );
  }
}

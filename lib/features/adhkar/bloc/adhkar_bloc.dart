import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/adhkar_repository.dart';
import 'adhkar_event.dart';
import 'adhkar_state.dart';

class AdhkarBloc extends Bloc<AdhkarEvent, AdhkarState> {
  final AdhkarRepository _repository;

  AdhkarBloc(this._repository) : super(AdhkarInitial()) {
    on<AdhkarLoadRequested>(_onLoadRequested);
    on<AdhkarSearched>(_onSearched);
  }

  Future<void> _onLoadRequested(
    AdhkarLoadRequested event,
    Emitter<AdhkarState> emit,
  ) async {
    emit(AdhkarLoading());
    try {
      final categories = await _repository.loadCategories();
      emit(
        AdhkarLoaded(categories: categories, filteredCategories: categories),
      );
    } catch (e) {
      emit(AdhkarError(e.toString()));
    }
  }

  Future<void> _onSearched(
    AdhkarSearched event,
    Emitter<AdhkarState> emit,
  ) async {
    final currentState = state;
    if (currentState is AdhkarLoaded) {
      if (event.query.isEmpty) {
        emit(
          AdhkarLoaded(
            categories: currentState.categories,
            filteredCategories: currentState.categories,
            searchQuery: '',
          ),
        );
      } else {
        final filtered = currentState.categories
            .where((c) => c.category.contains(event.query))
            .toList();
        emit(
          AdhkarLoaded(
            categories: currentState.categories,
            filteredCategories: filtered,
            searchQuery: event.query,
          ),
        );
      }
    }
  }
}

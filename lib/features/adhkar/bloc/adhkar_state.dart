import 'package:equatable/equatable.dart';
import '../../../data/models/adhkar_category.dart';

abstract class AdhkarState extends Equatable {
  const AdhkarState();

  @override
  List<Object?> get props => [];
}

class AdhkarInitial extends AdhkarState {}

class AdhkarLoading extends AdhkarState {}

class AdhkarLoaded extends AdhkarState {
  final List<AdhkarCategory> categories;
  final List<AdhkarCategory> filteredCategories;
  final String searchQuery;

  const AdhkarLoaded({
    required this.categories,
    required this.filteredCategories,
    this.searchQuery = '',
  });

  @override
  List<Object?> get props => [categories, filteredCategories, searchQuery];
}

class AdhkarError extends AdhkarState {
  final String message;

  const AdhkarError(this.message);

  @override
  List<Object?> get props => [message];
}

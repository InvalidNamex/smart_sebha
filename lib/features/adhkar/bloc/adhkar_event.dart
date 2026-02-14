import 'package:equatable/equatable.dart';

abstract class AdhkarEvent extends Equatable {
  const AdhkarEvent();

  @override
  List<Object?> get props => [];
}

class AdhkarLoadRequested extends AdhkarEvent {}

class AdhkarSearched extends AdhkarEvent {
  final String query;

  const AdhkarSearched(this.query);

  @override
  List<Object?> get props => [query];
}

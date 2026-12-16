import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vy_mobile/core/errors/exceptions.dart';
import 'package:vy_mobile/features/selections/data/datasources/selections_remote_datasource.dart';
import 'package:vy_mobile/features/selections/domain/entities/selection.dart';

// State
abstract class SelectionsState extends Equatable {
  const SelectionsState();
  @override
  List<Object?> get props => [];
}

class SelectionsInitial extends SelectionsState {
  const SelectionsInitial();
}

class SelectionsLoading extends SelectionsState {
  const SelectionsLoading();
}

class SelectionsLoaded extends SelectionsState {
  final List<Selection> selections;
  const SelectionsLoaded({required this.selections});
  @override
  List<Object?> get props => [selections];
}

class SelectionsError extends SelectionsState {
  final String message;
  const SelectionsError({required this.message});
  @override
  List<Object?> get props => [message];
}

// Cubit
class SelectionsCubit extends Cubit<SelectionsState> {
  final SelectionsRemoteDatasource _datasource;

  SelectionsCubit({required this._datasource})
      : super(const SelectionsInitial());

  Future<void> loadSelections() async {
    emit(const SelectionsLoading());
    try {
      final selections = await _datasource.getSelections();
      emit(SelectionsLoaded(selections: selections));
    } on ServerException catch (e) {
      emit(SelectionsError(message: e.message));
    } catch (e) {
      emit(const SelectionsError(message: 'Failed to load selections'));
    }
  }
}

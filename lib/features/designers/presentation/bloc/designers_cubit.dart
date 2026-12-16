import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vy_mobile/core/errors/exceptions.dart';
import 'package:vy_mobile/features/designers/data/datasources/designers_remote_datasource.dart';
import 'package:vy_mobile/features/designers/domain/entities/designer.dart';

// State
abstract class DesignersState extends Equatable {
  const DesignersState();
  @override
  List<Object?> get props => [];
}

class DesignersInitial extends DesignersState {
  const DesignersInitial();
}

class DesignersLoading extends DesignersState {
  const DesignersLoading();
}

class DesignersLoaded extends DesignersState {
  final List<Designer> designers;
  final int total;

  const DesignersLoaded({required this.designers, required this.total});

  @override
  List<Object?> get props => [designers, total];
}

class DesignersError extends DesignersState {
  final String message;
  const DesignersError({required this.message});
  @override
  List<Object?> get props => [message];
}

// Cubit
class DesignersCubit extends Cubit<DesignersState> {
  final DesignersRemoteDatasource _datasource;

  DesignersCubit({required this._datasource})
      : super(const DesignersInitial());

  Future<void> loadDesigners() async {
    emit(const DesignersLoading());
    try {
      final result = await _datasource.getDesigners(pageSize: 50);
      emit(DesignersLoaded(designers: result.items, total: result.total));
    } on ServerException catch (e) {
      emit(DesignersError(message: e.message));
    } catch (e) {
      emit(const DesignersError(message: 'Failed to load designers'));
    }
  }
}

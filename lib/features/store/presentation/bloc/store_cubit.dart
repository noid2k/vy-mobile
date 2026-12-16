import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vy_mobile/core/errors/exceptions.dart';
import 'package:vy_mobile/features/store/data/datasources/store_remote_datasource.dart';
import 'package:vy_mobile/features/store/domain/entities/product.dart';

// State
abstract class StoreState extends Equatable {
  const StoreState();
  @override
  List<Object?> get props => [];
}

class StoreInitial extends StoreState {
  const StoreInitial();
}

class StoreLoading extends StoreState {
  const StoreLoading();
}

class StoreLoaded extends StoreState {
  final List<Product> products;
  final int total;
  final int page;
  final bool hasMore;

  const StoreLoaded({
    required this.products,
    required this.total,
    required this.page,
    required this.hasMore,
  });

  @override
  List<Object?> get props => [products, total, page, hasMore];
}

class StoreError extends StoreState {
  final String message;
  const StoreError({required this.message});
  @override
  List<Object?> get props => [message];
}

// Cubit
class StoreCubit extends Cubit<StoreState> {
  final StoreRemoteDatasource _datasource;
  static const _pageSize = 20;

  StoreCubit({required this._datasource})
      : super(const StoreInitial());

  Future<void> loadProducts({String? search}) async {
    emit(const StoreLoading());
    try {
      final result = await _datasource.getProducts(
        page: 1,
        pageSize: _pageSize,
        search: search,
      );
      emit(StoreLoaded(
        products: result.items,
        total: result.total,
        page: 1,
        hasMore: result.items.length < result.total,
      ));
    } on ServerException catch (e) {
      emit(StoreError(message: e.message));
    } catch (e) {
      emit(const StoreError(message: 'Failed to load products'));
    }
  }

  Future<void> loadMore() async {
    final currentState = state;
    if (currentState is! StoreLoaded || !currentState.hasMore) return;

    try {
      final nextPage = currentState.page + 1;
      final result = await _datasource.getProducts(
        page: nextPage,
        pageSize: _pageSize,
      );
      final allProducts = [...currentState.products, ...result.items];
      emit(StoreLoaded(
        products: allProducts,
        total: result.total,
        page: nextPage,
        hasMore: allProducts.length < result.total,
      ));
    } catch (_) {
      // Keep current state on load-more failure
    }
  }
}

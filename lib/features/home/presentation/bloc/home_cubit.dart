import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vy_mobile/features/home/domain/usecases/get_home_page_usecase.dart';
import 'package:vy_mobile/features/home/presentation/bloc/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetHomePageUseCase _getHomePageUseCase;

  HomeCubit({required this._getHomePageUseCase})
      : super(const HomeInitial());

  Future<void> loadHomePage() async {
    emit(const HomeLoading());

    final result = await _getHomePageUseCase();

    if (result.failure != null) {
      emit(HomeError(message: result.failure!.message));
    } else {
      emit(HomeLoaded(homePage: result.homePage!));
    }
  }
}

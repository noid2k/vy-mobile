import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vy_mobile/features/auth/domain/usecases/check_auth_usecase.dart';
import 'package:vy_mobile/features/auth/domain/usecases/login_usecase.dart';
import 'package:vy_mobile/features/auth/domain/usecases/logout_usecase.dart';
import 'package:vy_mobile/features/auth/presentation/bloc/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase _loginUseCase;
  final LogoutUseCase _logoutUseCase;
  final CheckAuthUseCase _checkAuthUseCase;

  AuthCubit({
    required this._loginUseCase,
    required this._logoutUseCase,
    required this._checkAuthUseCase,
  })  : super(const AuthInitial());

  Future<void> checkAuthStatus() async {
    emit(const AuthLoading());

    final result = await _checkAuthUseCase();

    if (result.isAuthenticated) {
      emit(AuthAuthenticated(user: result.user));
    } else {
      emit(const AuthUnauthenticated());
    }
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(const AuthLoading());

    final result = await _loginUseCase(email: email, password: password);

    if (result.failure != null) {
      emit(AuthError(message: result.failure!.message));
    } else {
      emit(AuthAuthenticated(user: result.user));
    }
  }

  Future<void> logout() async {
    await _logoutUseCase();
    emit(const AuthUnauthenticated());
  }
}

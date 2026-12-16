import 'package:vy_mobile/core/errors/exceptions.dart';
import 'package:vy_mobile/core/errors/failures.dart';
import 'package:vy_mobile/core/storage/token_storage.dart';
import 'package:vy_mobile/core/utils/logger.dart';
import 'package:vy_mobile/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:vy_mobile/features/auth/domain/entities/user.dart';
import 'package:vy_mobile/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource _remoteDatasource;
  final TokenStorage _tokenStorage;

  AuthRepositoryImpl({
    required this._remoteDatasource,
    required this._tokenStorage,
  });

  @override
  Future<({User? user, Failure? failure})> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _remoteDatasource.login(
        email: email,
        password: password,
      );
      final user = response.user.toEntity();
      return (user: user, failure: null);
    } on ServerException catch (e) {
      return (user: null, failure: AuthFailure(message: e.message));
    } catch (e) {
      Log.e('Login error', e);
      return (
        user: null,
        failure: const AuthFailure(message: 'An unexpected error occurred')
      );
    }
  }

  @override
  Future<void> logout() async {
    await _tokenStorage.clearTokens();
  }

  @override
  Future<({User? user, bool isAuthenticated})> checkAuthStatus() async {
    final hasTokens = await _tokenStorage.hasTokens();
    if (!hasTokens) {
      return (user: null, isAuthenticated: false);
    }

    try {
      await _remoteDatasource.verifyToken();
      return (user: null, isAuthenticated: true);
    } on UnauthorizedException {
      await _tokenStorage.clearTokens();
      return (user: null, isAuthenticated: false);
    } catch (e) {
      Log.e('Auth check error', e);
      return (user: null, isAuthenticated: false);
    }
  }
}

import 'package:vy_mobile/core/errors/failures.dart';
import 'package:vy_mobile/features/auth/domain/entities/user.dart';

abstract class AuthRepository {
  Future<({User? user, Failure? failure})> login({
    required String email,
    required String password,
  });

  Future<void> logout();

  Future<({User? user, bool isAuthenticated})> checkAuthStatus();
}

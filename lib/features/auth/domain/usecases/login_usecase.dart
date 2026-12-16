import 'package:vy_mobile/core/errors/failures.dart';
import 'package:vy_mobile/features/auth/domain/entities/user.dart';
import 'package:vy_mobile/features/auth/domain/repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository _repository;

  LoginUseCase(this._repository);

  Future<({User? user, Failure? failure})> call({
    required String email,
    required String password,
  }) {
    return _repository.login(email: email, password: password);
  }
}

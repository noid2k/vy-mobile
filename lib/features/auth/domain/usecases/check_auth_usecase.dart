import 'package:vy_mobile/features/auth/domain/entities/user.dart';
import 'package:vy_mobile/features/auth/domain/repositories/auth_repository.dart';

class CheckAuthUseCase {
  final AuthRepository _repository;

  CheckAuthUseCase(this._repository);

  Future<({User? user, bool isAuthenticated})> call() =>
      _repository.checkAuthStatus();
}

import 'package:flutter_test/flutter_test.dart';
import 'package:vy_mobile/features/auth/data/models/login_response_model.dart';

void main() {
  test('login response maps the authenticated user to the domain model', () {
    final response = LoginResponseModel.fromJson({
      'message': 'Login successful',
      'user': {
        'id': 42,
        'username': 'Test',
        'email': 'test@example.com',
        'role': 'user',
      },
    });

    final user = response.user.toEntity();
    expect(user.id, 42);
    expect(user.email, 'test@example.com');
    expect(user.role, 'user');
    expect(response.user.copyWith(username: 'Updated').username, 'Updated');
    expect(user.username, 'Test');
  });
}

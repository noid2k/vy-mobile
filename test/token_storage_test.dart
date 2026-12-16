import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vy_mobile/core/storage/token_storage.dart';

void main() {
  test('saves and clears both session tokens', () async {
    FlutterSecureStorage.setMockInitialValues({});
    final storage = TokenStorage();

    expect(await storage.hasTokens(), isFalse);
    await storage.saveTokens(accessToken: 'access', refreshToken: 'refresh');
    expect(await storage.getAccessToken(), 'access');
    expect(await storage.getRefreshToken(), 'refresh');

    await storage.clearTokens();
    expect(await storage.hasTokens(), isFalse);
    expect(await storage.getRefreshToken(), isNull);
  });
}

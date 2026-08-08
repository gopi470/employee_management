import '../models/user_model.dart';
import '../../shared/dummy_data/mock_data.dart';
import '../network/interceptors/auth_interceptor.dart';

/// Contract for all authentication operations.
abstract class AuthRepository {
  Future<UserModel> login(String employeeId, String password, String role);
  Future<void> logout();
  Future<UserModel?> getCurrentUser();
  Future<bool> isAuthenticated();
}

/// Mock implementation — simulates 600ms network latency using [MockData].
/// Phase 4: replace with [ApiAuthRepository] that calls [ApiEndpoints.login].
class MockAuthRepository implements AuthRepository {
  @override
  Future<UserModel> login(String employeeId, String password, String role) async {
    await Future.delayed(const Duration(milliseconds: 600));

    final rawUser = MockData.mockUsers.firstWhere(
      (u) => u['role'] == role,
      orElse: () => MockData.mockUsers.first,
    );

    final user = UserModel.fromJson(rawUser);
    const mockToken = 'mock_jwt_token_lusailgss_2026';

    await AuthInterceptor.saveToken(mockToken);
    return user.copyWith(token: mockToken);
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 200));
    await AuthInterceptor.clearToken();
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    final token = await AuthInterceptor.getToken();
    if (token == null) return null;
    await Future.delayed(const Duration(milliseconds: 300));
    return UserModel.fromJson(MockData.mockUsers.first);
  }

  @override
  Future<bool> isAuthenticated() async {
    final token = await AuthInterceptor.getToken();
    return token != null && token.isNotEmpty;
  }
}

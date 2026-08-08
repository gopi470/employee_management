import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../constants/app_constants.dart';
import '../../shared/dummy_data/mock_data.dart';

class AuthState {
  final Map<String, dynamic>? currentUser;
  final UserRole activeRole;
  final bool isAuthenticated;
  final bool isLoading;

  const AuthState({
    this.currentUser,
    this.activeRole = UserRole.employee,
    this.isAuthenticated = false,
    this.isLoading = false,
  });

  AuthState copyWith({
    Map<String, dynamic>? currentUser,
    UserRole? activeRole,
    bool? isAuthenticated,
    bool? isLoading,
  }) {
    return AuthState(
      currentUser: currentUser ?? this.currentUser,
      activeRole: activeRole ?? this.activeRole,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState());

  void login(UserRole role) {
    state = state.copyWith(isLoading: true);
    Future.delayed(const Duration(milliseconds: 600), () {
      final user = MockData.mockUsers.firstWhere(
        (u) => u['role'] == role.name,
        orElse: () => MockData.mockUsers.first,
      );
      state = state.copyWith(
        currentUser: user,
        activeRole: role,
        isAuthenticated: true,
        isLoading: false,
      );
    });
  }

  void switchRole(UserRole role) {
    final user = MockData.mockUsers.firstWhere(
      (u) => u['role'] == role.name,
      orElse: () => MockData.mockUsers.first,
    );
    state = state.copyWith(
      currentUser: user,
      activeRole: role,
    );
  }

  void logout() {
    state = const AuthState();
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../constants/app_constants.dart';
import '../models/user_model.dart';
import '../repositories/auth_repository.dart';
import '../services/session_service.dart';
import 'repository_providers.dart';

class AuthState {
  final UserModel? currentUser;
  final UserRole activeRole;
  final bool isAuthenticated;
  final bool isLoading;
  final String? error;

  const AuthState({
    this.currentUser,
    this.activeRole = UserRole.employee,
    this.isAuthenticated = false,
    this.isLoading = false,
    this.error,
  });

  AuthState copyWith({
    UserModel? currentUser,
    UserRole? activeRole,
    bool? isAuthenticated,
    bool? isLoading,
    String? error,
    bool clearError = false,
    bool clearUser = false,
  }) {
    return AuthState(
      currentUser: clearUser ? null : (currentUser ?? this.currentUser),
      activeRole: activeRole ?? this.activeRole,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }

  /// Convenience accessor — returns currentUser as a Map for backward compat with UI.
  Map<String, dynamic>? get currentUserMap => currentUser?.toJson();
}

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _repo;

  AuthNotifier(this._repo) : super(const AuthState()) {
    tryAutoLogin();
  }

  Future<void> tryAutoLogin() async {
    final user = await SessionService.instance.getSavedUserSession();
    if (user != null) {
      final roleStr = user.role;
      final role = UserRole.values.firstWhere(
        (r) => r.name == roleStr,
        orElse: () => UserRole.employee,
      );
      state = state.copyWith(
        currentUser: user,
        activeRole: role,
        isAuthenticated: true,
      );
    }
  }

  Future<void> login(UserRole role) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final user = await _repo.login('EMP001', 'password', role.name);
      await SessionService.instance.saveUserSession(user);
      state = state.copyWith(
        currentUser: user,
        activeRole: role,
        isAuthenticated: true,
        isLoading: false,
        clearError: true,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> logout() async {
    try {
      await _repo.logout();
      await SessionService.instance.clearSession();
    } finally {
      state = const AuthState();
    }
  }

  void switchRole(UserRole role) {
    state = state.copyWith(activeRole: role);
  }

  void clearError() {
    state = state.copyWith(clearError: true);
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  return AuthNotifier(repo);
});

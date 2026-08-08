import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/payroll_model.dart';
import '../repositories/accounts_repository.dart';
import 'repository_providers.dart';

class AccountsState {
  final List<PayrollEntry> payrollList;
  final bool isLoading;
  final String? error;
  final String? successMessage;

  const AccountsState({
    this.payrollList = const [],
    this.isLoading = false,
    this.error,
    this.successMessage,
  });

  AccountsState copyWith({
    List<PayrollEntry>? payrollList,
    bool? isLoading,
    String? error,
    String? successMessage,
    bool clearError = false,
    bool clearSuccess = false,
  }) {
    return AccountsState(
      payrollList: payrollList ?? this.payrollList,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      successMessage: clearSuccess ? null : (successMessage ?? this.successMessage),
    );
  }
}

class AccountsNotifier extends StateNotifier<AccountsState> {
  final AccountsRepository _repo;

  AccountsNotifier(this._repo) : super(const AccountsState()) {
    _loadPayroll();
  }

  Future<void> _loadPayroll() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final list = await _repo.getPayrollList();
      state = state.copyWith(payrollList: list, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> processAllPayroll() async {
    state = state.copyWith(isLoading: true, clearError: true, clearSuccess: true);
    try {
      final processed = await _repo.processPayroll();
      state = state.copyWith(
        payrollList: processed,
        isLoading: false,
        successMessage: 'All payroll entries processed successfully.',
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void clearError() => state = state.copyWith(clearError: true);
  void clearSuccess() => state = state.copyWith(clearSuccess: true);
}

final accountsProvider =
    StateNotifierProvider<AccountsNotifier, AccountsState>((ref) {
  final repo = ref.watch(accountsRepositoryProvider);
  return AccountsNotifier(repo);
});

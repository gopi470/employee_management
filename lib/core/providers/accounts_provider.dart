import 'package:flutter_riverpod/flutter_riverpod.dart';

class AccountsState {
  final List<Map<String, dynamic>> payrollList;

  const AccountsState({
    this.payrollList = const [
      {'id': 'EMP001', 'name': 'Ahmed Al-Mansoori', 'salary': '12,500 QAR', 'subtitle': 'Work Days: 26 • Overtime: 14 hrs', 'status': 'Pending'},
      {'id': 'HR002', 'name': 'Fatima Al-Kuwari', 'salary': '18,000 QAR', 'subtitle': 'Work Days: 26 • Overtime: 0 hrs', 'status': 'Pending'},
      {'id': 'ACC003', 'name': 'Tariq Hassan', 'salary': '16,500 QAR', 'subtitle': 'Work Days: 26 • Overtime: 5 hrs', 'status': 'Pending'},
    ],
  });

  AccountsState copyWith({
    List<Map<String, dynamic>>? payrollList,
  }) {
    return AccountsState(
      payrollList: payrollList ?? this.payrollList,
    );
  }
}

class AccountsNotifier extends StateNotifier<AccountsState> {
  AccountsNotifier() : super(const AccountsState());

  void processAllPayroll() {
    final updated = state.payrollList.map((item) {
      return {...item, 'status': 'Processed'};
    }).toList();
    state = state.copyWith(payrollList: updated);
  }
}

final accountsProvider = StateNotifierProvider<AccountsNotifier, AccountsState>((ref) {
  return AccountsNotifier();
});

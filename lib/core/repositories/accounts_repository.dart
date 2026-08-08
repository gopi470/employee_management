import '../models/payroll_model.dart';

/// Contract for all accounts/finance operations.
abstract class AccountsRepository {
  Future<List<PayrollEntry>> getPayrollList();
  Future<List<PayrollEntry>> processPayroll();
}

/// Mock implementation — simulates network latency.
/// Phase 4: replace with [ApiAccountsRepository].
class MockAccountsRepository implements AccountsRepository {
  List<PayrollEntry> _payrollList = const [
    PayrollEntry(
      id: 'EMP001',
      name: 'Ahmed Al-Mansoori',
      salary: '12,500 QAR',
      subtitle: 'Work Days: 26 • Overtime: 14 hrs',
      status: 'Pending',
    ),
    PayrollEntry(
      id: 'HR002',
      name: 'Fatima Al-Kuwari',
      salary: '18,000 QAR',
      subtitle: 'Work Days: 26 • Overtime: 0 hrs',
      status: 'Pending',
    ),
    PayrollEntry(
      id: 'ACC003',
      name: 'Tariq Hassan',
      salary: '16,500 QAR',
      subtitle: 'Work Days: 26 • Overtime: 5 hrs',
      status: 'Pending',
    ),
    PayrollEntry(
      id: 'ADM001',
      name: 'Khalid Al-Thani',
      salary: '28,000 QAR',
      subtitle: 'Work Days: 26 • Overtime: 0 hrs',
      status: 'Pending',
    ),
  ];

  @override
  Future<List<PayrollEntry>> getPayrollList() async {
    await Future.delayed(const Duration(milliseconds: 450));
    return List.unmodifiable(_payrollList);
  }

  @override
  Future<List<PayrollEntry>> processPayroll() async {
    await Future.delayed(const Duration(milliseconds: 800));
    _payrollList = _payrollList
        .map((entry) => entry.copyWith(status: 'Processed'))
        .toList();
    return List.unmodifiable(_payrollList);
  }
}

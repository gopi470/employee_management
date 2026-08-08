import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/constants/app_constants.dart';
import 'core/providers/auth_provider.dart';
import 'core/providers/settings_provider.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/login_screen.dart';
import 'features/auth/splash_screen.dart';
import 'features/dashboard/accounts_dashboard.dart';
import 'features/dashboard/admin_dashboard.dart';
import 'features/dashboard/driver_dashboard.dart';
import 'features/dashboard/employee_dashboard.dart';
import 'features/dashboard/hr_dashboard.dart';
import 'features/attendance/attendance_screen.dart';
import 'features/leave/leave_screen.dart';
import 'features/uniform/uniform_screen.dart';
import 'features/driver/fuel_request_screen.dart';
import 'features/driver/vehicle_inspection_screen.dart';
import 'features/hr/employee_directory_screen.dart';
import 'features/accounts/payroll_screen.dart';
import 'features/notifications/notifications_screen.dart';
import 'features/profile/profile_screen.dart';

import 'package:google_fonts/google_fonts.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  runApp(
    const ProviderScope(
      child: LusailGSSApp(),
    ),
  );
}

class LusailGSSApp extends ConsumerStatefulWidget {
  const LusailGSSApp({super.key});

  @override
  ConsumerState<LusailGSSApp> createState() => _LusailGSSAppState();
}

class _LusailGSSAppState extends ConsumerState<LusailGSSApp> {
  bool _showSplash = true;
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final settingsState = ref.watch(settingsProvider);

    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: settingsState.themeMode,
      home: _showSplash
          ? SplashScreen(
              onFinish: () => setState(() => _showSplash = false),
            )
          : !authState.isAuthenticated
              ? const LoginScreen()
              : _buildMainShell(authState.activeRole),
    );
  }

  Widget _buildMainShell(UserRole role) {
    final pages = _getPagesForRole(role);
    final destinations = _getDestinationsForRole(role);

    // Clamp index in case role switched and new role has fewer tabs
    final safeIndex = _currentIndex < pages.length ? _currentIndex : 0;

    return Scaffold(
      body: IndexedStack(
        index: safeIndex,
        children: pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Theme.of(context).colorScheme.outline,
              width: 0.5,
            ),
          ),
        ),
        child: NavigationBar(
          selectedIndex: safeIndex,
          onDestinationSelected: (index) {
            setState(() => _currentIndex = index);
          },
          destinations: destinations,
          animationDuration: const Duration(milliseconds: 300),
        ),
      ),
    );
  }

  List<Widget> _getPagesForRole(UserRole role) {
    switch (role) {
      case UserRole.employee:
        return const [
          EmployeeDashboard(),
          AttendanceScreen(),
          LeaveScreen(),
          UniformScreen(),
          ProfileScreen(),
        ];
      case UserRole.driver:
        return const [
          DriverDashboard(),
          AttendanceScreen(),
          FuelRequestScreen(),
          VehicleInspectionScreen(),
          ProfileScreen(),
        ];
      case UserRole.hr:
        return const [
          HrDashboard(),
          EmployeeDirectoryScreen(),
          LeaveScreen(),
          NotificationsScreen(),
          ProfileScreen(),
        ];
      case UserRole.accounts:
        return const [
          AccountsDashboard(),
          PayrollScreen(),
          NotificationsScreen(),
          ProfileScreen(),
        ];
      case UserRole.admin:
        return const [
          AdminDashboard(),
          EmployeeDirectoryScreen(),
          PayrollScreen(),
          ProfileScreen(),
        ];
    }
  }

  List<NavigationDestination> _getDestinationsForRole(UserRole role) {
    switch (role) {
      case UserRole.employee:
        return const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.fingerprint), selectedIcon: Icon(Icons.fingerprint), label: 'Attendance'),
          NavigationDestination(icon: Icon(Icons.event_note_outlined), selectedIcon: Icon(Icons.event_note_rounded), label: 'Leave'),
          NavigationDestination(icon: Icon(Icons.checkroom_outlined), selectedIcon: Icon(Icons.checkroom_rounded), label: 'Uniforms'),
          NavigationDestination(icon: Icon(Icons.person_outline_rounded), selectedIcon: Icon(Icons.person_rounded), label: 'Profile'),
        ];
      case UserRole.driver:
        return const [
          NavigationDestination(icon: Icon(Icons.directions_car_outlined), selectedIcon: Icon(Icons.directions_car_rounded), label: 'Trips'),
          NavigationDestination(icon: Icon(Icons.fingerprint), selectedIcon: Icon(Icons.fingerprint), label: 'Attendance'),
          NavigationDestination(icon: Icon(Icons.local_gas_station_outlined), selectedIcon: Icon(Icons.local_gas_station_rounded), label: 'Fuel'),
          NavigationDestination(icon: Icon(Icons.fact_check_outlined), selectedIcon: Icon(Icons.fact_check_rounded), label: 'Inspection'),
          NavigationDestination(icon: Icon(Icons.person_outline_rounded), selectedIcon: Icon(Icons.person_rounded), label: 'Profile'),
        ];
      case UserRole.hr:
        return const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard_rounded), label: 'HR Home'),
          NavigationDestination(icon: Icon(Icons.people_alt_outlined), selectedIcon: Icon(Icons.people_alt_rounded), label: 'Staff'),
          NavigationDestination(icon: Icon(Icons.event_available_outlined), selectedIcon: Icon(Icons.event_available_rounded), label: 'Leaves'),
          NavigationDestination(icon: Icon(Icons.notifications_outlined), selectedIcon: Icon(Icons.notifications_rounded), label: 'Alerts'),
          NavigationDestination(icon: Icon(Icons.person_outline_rounded), selectedIcon: Icon(Icons.person_rounded), label: 'Profile'),
        ];
      case UserRole.accounts:
        return const [
          NavigationDestination(icon: Icon(Icons.account_balance_wallet_outlined), selectedIcon: Icon(Icons.account_balance_wallet_rounded), label: 'Accounts'),
          NavigationDestination(icon: Icon(Icons.payments_outlined), selectedIcon: Icon(Icons.payments_rounded), label: 'Payroll'),
          NavigationDestination(icon: Icon(Icons.notifications_outlined), selectedIcon: Icon(Icons.notifications_rounded), label: 'Alerts'),
          NavigationDestination(icon: Icon(Icons.person_outline_rounded), selectedIcon: Icon(Icons.person_rounded), label: 'Profile'),
        ];
      case UserRole.admin:
        return const [
          NavigationDestination(icon: Icon(Icons.admin_panel_settings_outlined), selectedIcon: Icon(Icons.admin_panel_settings_rounded), label: 'Admin'),
          NavigationDestination(icon: Icon(Icons.people_alt_outlined), selectedIcon: Icon(Icons.people_alt_rounded), label: 'Staff'),
          NavigationDestination(icon: Icon(Icons.payments_outlined), selectedIcon: Icon(Icons.payments_rounded), label: 'Payroll'),
          NavigationDestination(icon: Icon(Icons.person_outline_rounded), selectedIcon: Icon(Icons.person_rounded), label: 'Profile'),
        ];
    }
  }
}

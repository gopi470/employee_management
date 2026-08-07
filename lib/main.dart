import 'package:flutter/material.dart';
import 'core/constants/app_constants.dart';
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

void main() {
  runApp(const LusailGSSApp());
}

class LusailGSSApp extends StatefulWidget {
  const LusailGSSApp({super.key});

  @override
  State<LusailGSSApp> createState() => _LusailGSSAppState();
}

class _LusailGSSAppState extends State<LusailGSSApp> {
  bool _showSplash = true;
  bool _isLoggedIn = false;
  UserRole _currentRole = UserRole.employee;
  int _currentIndex = 0;

  void _handleLogin(UserRole role) {
    setState(() {
      _currentRole = role;
      _isLoggedIn = true;
      _currentIndex = 0;
    });
  }

  void _handleLogout() {
    setState(() {
      _isLoggedIn = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LusailGSS Employee Portal',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: _showSplash
          ? SplashScreen(
              onFinish: () => setState(() => _showSplash = false),
            )
          : !_isLoggedIn
              ? LoginScreen(onLoginSuccess: _handleLogin)
              : _buildMainShell(),
    );
  }

  Widget _buildMainShell() {
    final List<Widget> pages = _getPagesForRole(_currentRole);
    final List<BottomNavigationBarItem> navItems = _getNavItemsForRole(_currentRole);

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
        items: navItems,
      ),
    );
  }

  List<Widget> _getPagesForRole(UserRole role) {
    switch (role) {
      case UserRole.employee:
        return [
          EmployeeDashboard(onLogout: _handleLogout),
          const AttendanceScreen(),
          const LeaveScreen(),
          const UniformScreen(),
          ProfileScreen(onLogout: _handleLogout),
        ];
      case UserRole.driver:
        return [
          DriverDashboard(onLogout: _handleLogout),
          const AttendanceScreen(),
          const FuelRequestScreen(),
          const VehicleInspectionScreen(),
          ProfileScreen(onLogout: _handleLogout),
        ];
      case UserRole.hr:
        return [
          HrDashboard(onLogout: _handleLogout),
          const EmployeeDirectoryScreen(),
          const LeaveScreen(),
          const NotificationsScreen(),
          ProfileScreen(onLogout: _handleLogout),
        ];
      case UserRole.accounts:
        return [
          AccountsDashboard(onLogout: _handleLogout),
          const PayrollScreen(),
          const NotificationsScreen(),
          ProfileScreen(onLogout: _handleLogout),
        ];
      case UserRole.admin:
        return [
          AdminDashboard(onLogout: _handleLogout),
          const EmployeeDirectoryScreen(),
          const PayrollScreen(),
          ProfileScreen(onLogout: _handleLogout),
        ];
    }
  }

  List<BottomNavigationBarItem> _getNavItemsForRole(UserRole role) {
    switch (role) {
      case UserRole.employee:
        return const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.fingerprint), label: 'Attendance'),
          BottomNavigationBarItem(icon: Icon(Icons.event_note), label: 'Leave'),
          BottomNavigationBarItem(icon: Icon(Icons.checkroom), label: 'Uniform'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ];
      case UserRole.driver:
        return const [
          BottomNavigationBarItem(icon: Icon(Icons.directions_car_outlined), label: 'Trips'),
          BottomNavigationBarItem(icon: Icon(Icons.fingerprint), label: 'Attendance'),
          BottomNavigationBarItem(icon: Icon(Icons.local_gas_station_outlined), label: 'Fuel'),
          BottomNavigationBarItem(icon: Icon(Icons.fact_check_outlined), label: 'Inspection'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ];
      case UserRole.hr:
        return const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard_outlined), label: 'HR Home'),
          BottomNavigationBarItem(icon: Icon(Icons.people_alt_outlined), label: 'Staff'),
          BottomNavigationBarItem(icon: Icon(Icons.event_available), label: 'Leaves'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_none), label: 'Alerts'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ];
      case UserRole.accounts:
        return const [
          BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet_outlined), label: 'Accounts'),
          BottomNavigationBarItem(icon: Icon(Icons.payments_outlined), label: 'Payroll'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_none), label: 'Alerts'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ];
      case UserRole.admin:
        return const [
          BottomNavigationBarItem(icon: Icon(Icons.admin_panel_settings_outlined), label: 'Admin'),
          BottomNavigationBarItem(icon: Icon(Icons.people_alt_outlined), label: 'Staff'),
          BottomNavigationBarItem(icon: Icon(Icons.payments_outlined), label: 'Payroll'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ];
    }
  }
}

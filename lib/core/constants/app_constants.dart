import 'package:flutter/material.dart';

enum UserRole {
  employee('General Employee'),
  driver('Driver'),
  hr('HR Manager'),
  accounts('Accounts Officer'),
  admin('System Administrator');

  final String label;
  const UserRole(this.label);
}

class AppConstants {
  AppConstants._();

  static const String appName = 'LusailGSS Portal';
  static const String companyName = 'Lusail General Services';

  // Spacing & Radius
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  static const double radiusXL = 24.0;
}

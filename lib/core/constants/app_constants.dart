// No Flutter import needed here — only pure constants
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
  static const String companyTagline = 'Employee & Fleet Management System';

  // ── Border Radius ────────────────────────────────────────────────────────────
  static const double radiusXS = 4.0;
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  static const double radiusXL = 24.0;
  static const double radiusXXL = 32.0;
  static const double radiusCircle = 100.0;

  // ── Spacing Scale ────────────────────────────────────────────────────────────
  static const double spaceXXS = 2.0;
  static const double spaceXS = 4.0;
  static const double spaceS = 8.0;
  static const double spaceM = 12.0;
  static const double spaceL = 16.0;
  static const double spaceXL = 20.0;
  static const double spaceXXL = 24.0;
  static const double space3XL = 32.0;
  static const double space4XL = 40.0;
  static const double space5XL = 48.0;

  // ── Icon Sizes ───────────────────────────────────────────────────────────────
  static const double iconXS = 14.0;
  static const double iconS = 18.0;
  static const double iconM = 22.0;
  static const double iconL = 28.0;
  static const double iconXL = 36.0;

  // ── Card / Component ─────────────────────────────────────────────────────────
  static const double cardPaddingH = 20.0;
  static const double cardPaddingV = 18.0;
  static const double pagePaddingH = 20.0;
  static const double pagePaddingV = 16.0;
  static const double sectionSpacing = 28.0;
  static const double itemSpacing = 12.0;
  static const double tightSpacing = 6.0;

  // ── Elevation / Shadow ───────────────────────────────────────────────────────
  static const double elevationXS = 1.0;
  static const double elevationS = 2.0;
  static const double elevationM = 4.0;
  static const double elevationL = 8.0;
}

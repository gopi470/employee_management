import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/providers/auth_provider.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/app_text_field.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  UserRole _selectedRole = UserRole.employee;
  final _idController = TextEditingController(text: 'EMP001');
  final _passwordController = TextEditingController(text: '••••••••');
  bool _obscurePassword = true;

  void _handleLogin() {
    ref.read(authProvider.notifier).login(_selectedRole);
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // ── Gradient Header Panel ────────────────────────────────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: size.height * 0.34,
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.gradientStart, AppColors.gradientEnd],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(AppConstants.radiusXXL),
                  bottomRight: Radius.circular(AppConstants.radiusXXL),
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.pagePaddingH + 4,
                    vertical: AppConstants.spaceXXL,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Logo lockup
                      Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(AppConstants.radiusM),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.3),
                              ),
                            ),
                            child: const Icon(
                              Icons.corporate_fare_rounded,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: AppConstants.spaceM),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'LUSAIL GSS',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.5,
                                ),
                              ),
                              Text(
                                AppConstants.companyTagline,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.65),
                                  fontSize: 11,
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      const Spacer(),

                      const Text(
                        'Sign In',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                        ),
                      ),
                      const SizedBox(height: AppConstants.spaceXS),
                      Text(
                        'Access your corporate account',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.65),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ── Form Panel ──────────────────────────────────────────────────
          Positioned(
            top: size.height * 0.29,
            left: 0,
            right: 0,
            bottom: 0,
            child: SingleChildScrollView(
              padding: EdgeInsets.only(
                top: size.height * 0.06,
                left: AppConstants.pagePaddingH,
                right: AppConstants.pagePaddingH,
                bottom: 32,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Role Selector Label
                  Text(
                    'Select Portal Role',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: AppConstants.spaceM),

                  // ── Role Chip Row ──────────────────────────────────────
                  SizedBox(
                    height: 42,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: UserRole.values.map((role) {
                        final isSelected = role == _selectedRole;
                        return Padding(
                          padding: const EdgeInsets.only(right: AppConstants.spaceS),
                          child: FilterChip(
                            label: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _getRoleIcon(role),
                                  size: 14,
                                  color: isSelected ? Colors.white : AppColors.textSecondaryLight,
                                ),
                                const SizedBox(width: 5),
                                Text(role.label),
                              ],
                            ),
                            selected: isSelected,
                            onSelected: (_) => setState(() => _selectedRole = role),
                            selectedColor: AppColors.primary,
                            checkmarkColor: Colors.white,
                            labelStyle: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: isSelected ? Colors.white : AppColors.textSecondaryLight,
                            ),
                            backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                            side: BorderSide(
                              color: isSelected ? AppColors.primary : AppColors.cardBorderLight,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(AppConstants.radiusCircle),
                            ),
                            showCheckmark: false,
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  const SizedBox(height: AppConstants.spaceXXL),

                  AppTextField(
                    label: 'Employee ID',
                    hint: 'e.g. EMP001',
                    prefixIcon: Icons.badge_outlined,
                    controller: _idController,
                  ),
                  const SizedBox(height: AppConstants.spaceXL),
                  AppTextField(
                    label: 'Password',
                    hint: 'Enter your password',
                    prefixIcon: Icons.lock_outline_rounded,
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        size: 18,
                      ),
                      onPressed: () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                    ),
                  ),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text('Forgot Password?'),
                    ),
                  ),

                  const SizedBox(height: AppConstants.spaceL),

                  AppPrimaryButton(
                    text: 'Sign in as ${_selectedRole.label}',
                    icon: Icons.login_rounded,
                    isLoading: authState.isLoading,
                    onPressed: _handleLogin,
                  ),

                  const SizedBox(height: AppConstants.spaceXXL),

                  // Security note
                  Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.lock_outlined,
                          size: 12,
                          color: AppColors.textMutedLight,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Secured by 256-bit TLS encryption',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.textMutedLight,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getRoleIcon(UserRole role) {
    switch (role) {
      case UserRole.employee:
        return Icons.person_outline;
      case UserRole.driver:
        return Icons.directions_car_outlined;
      case UserRole.hr:
        return Icons.people_alt_outlined;
      case UserRole.accounts:
        return Icons.account_balance_wallet_outlined;
      case UserRole.admin:
        return Icons.admin_panel_settings_outlined;
    }
  }
}

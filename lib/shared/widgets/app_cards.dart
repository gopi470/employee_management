import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';

// ── Stat Card ─────────────────────────────────────────────────────────────────
class AppStatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final String? subtitle;
  final Color? accentBorderColor;

  const AppStatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    this.color = AppColors.primary,
    this.subtitle,
    this.accentBorderColor,
  });

  @override
  Widget build(BuildContext context) {
    final accent = accentBorderColor ?? color;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(AppConstants.radiusL),
        border: Border(
          left: BorderSide(color: accent, width: 3.5),
          top: BorderSide(color: isDark ? AppColors.cardBorderDark : AppColors.cardBorderLight, width: 1),
          right: BorderSide(color: isDark ? AppColors.cardBorderDark : AppColors.cardBorderLight, width: 1),
          bottom: BorderSide(color: isDark ? AppColors.cardBorderDark : AppColors.cardBorderLight, width: 1),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.cardPaddingH),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          letterSpacing: 0.4,
                          fontWeight: FontWeight.w600,
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AppConstants.radiusS),
                  ),
                  child: Icon(icon, color: color, size: AppConstants.iconS),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spaceM),
            Text(
              value,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 26,
                    color: color,
                    letterSpacing: -0.5,
                  ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: AppConstants.spaceXS),
              Text(
                subtitle!,
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ── Status Badge ──────────────────────────────────────────────────────────────
class AppStatusBadge extends StatelessWidget {
  final String status;
  final Color? customColor;

  const AppStatusBadge({
    super.key,
    required this.status,
    this.customColor,
  });

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;

    switch (status.toLowerCase()) {
      case 'present':
      case 'approved':
      case 'completed':
      case 'processed':
      case 'online':
        bg = AppColors.successContainer;
        fg = AppColors.success;
        break;
      case 'in progress':
      case 'active trip':
      case 'passed today':
        bg = AppColors.infoContainer;
        fg = AppColors.info;
        break;
      case 'pending':
      case 'assigned':
      case 'late':
      case 'ready to process':
        bg = AppColors.warningContainer;
        fg = AppColors.tertiary;
        break;
      case 'rejected':
      case 'absent':
      case 'breakdown':
      case 'logged out':
        bg = AppColors.errorContainer;
        fg = AppColors.error;
        break;
      default:
        bg = AppColors.infoContainer;
        fg = AppColors.info;
    }

    if (customColor != null) {
      bg = customColor!.withValues(alpha: 0.12);
      fg = customColor!;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppConstants.radiusCircle),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: fg,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}

// ── Section Header ────────────────────────────────────────────────────────────
class AppSectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const AppSectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                letterSpacing: -0.1,
              ),
        ),
        if (actionLabel != null)
          TextButton(
            onPressed: onAction,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(actionLabel!),
          ),
      ],
    );
  }
}

// ── Info Row (label + value inline) ──────────────────────────────────────────
class AppInfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? iconColor;

  const AppInfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final color = iconColor ?? AppColors.textSecondaryLight;
    return Row(
      children: [
        Icon(icon, size: AppConstants.iconXS, color: color),
        const SizedBox(width: AppConstants.spaceS),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            value,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';

class QuickActionsGrid extends StatelessWidget {
  const QuickActionsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildAction(
          icon: Icons.add_circle_outline,
          label: 'New Reading',
          isPrimary: true,
        ),
        _buildAction(
          icon: Icons.history,
          label: 'History',
          isPrimary: false,
        ),
        _buildAction(
          icon: Icons.leaderboard,
          label: 'Stats',
          isPrimary: false,
        ),
        _buildAction(
          icon: Icons.notifications_active_outlined,
          label: 'Alerts',
          isPrimary: false,
        ),
      ],
    );
  }

  Widget _buildAction({
    required IconData icon,
    required String label,
    required bool isPrimary,
  }) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: isPrimary
                ? AppColors.primaryContainer
                : AppColors.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isPrimary
                ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 4),
              ),
            ]
                : null,
          ),
          child: Icon(
            icon,
            color: isPrimary
                ? AppColors.onPrimaryContainer
                : AppColors.onSurface,
            size: 28,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTextStyles.labelSm.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
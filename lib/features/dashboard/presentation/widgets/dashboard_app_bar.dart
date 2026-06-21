import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';

class DashboardAppBar extends StatelessWidget {
  const DashboardAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primaryFixed, width: 2),
              image: const DecorationImage(
                image: NetworkImage(
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuCeNg45i32Y1W12PADrVoxtZoWLHDNHsraZcv61pzQjxbwuHFVO61pmykCkbljZD2lxV7woCQALR82o3E5fU3AalLyD3fLfYXvNCRZgJHzvYBRoo4Rg2PGEVooQIBYiVk7rbpn_LQ3o9axr5X5HuEY8VHAlBAqa3c4oZcQ3w4r-MAbDOs6OMpzK_sHDYZHR6gqn7tduH81wmZ03DopuayD4-qxW7FODasGg1sRD9GPqJQS4nMNuz95UDIauNLpGPOpULcXYZzjbL-0',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good Morning',
                  style: AppTextStyles.labelSm,
                ),
                Text(
                  'John',
                  style: AppTextStyles.headlineSm.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          // Bouton de notification
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () {},
              padding: EdgeInsets.zero,
              icon: const Icon(
                Icons.notifications_outlined,
                color: AppColors.primary,
                size: 28,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../widget/fcm_notification_banner.dart';
import '../widget/priority_badge.dart';

class TaskDetailsScreen extends StatelessWidget {
  const TaskDetailsScreen({
    super.key,
    this.title = 'Complete Flutter Assignment',
    this.description =
    'Implement Firebase Auth, Cloud Firestore, FCM Push Notifications, and Flutter Local Notifications foreground handling.',
    this.statusText = 'Pending',
    this.priority = AppConstants.priorityHigh,
    this.dueDateText = 'Due: Dec 15, 2026, 5:00 PM',
    this.createdDateText = 'Created: Dec 13, 2026',
    this.buttonText = 'Mark as Completed',
    this.showNotificationBanner = false,
    this.onEditTap,
    this.onDeleteTap,
    this.onActionButtonTap,
    this.onBannerTap,
    this.onBannerExpandTap,
  });

  final String title;
  final String description;
  final String statusText;
  final String priority;
  final String dueDateText;
  final String createdDateText;
  final String buttonText;
  final bool showNotificationBanner;
  final VoidCallback? onEditTap;
  final VoidCallback? onDeleteTap;
  final VoidCallback? onActionButtonTap;
  final VoidCallback? onBannerTap;
  final VoidCallback? onBannerExpandTap;

  @override
  Widget build(BuildContext context) {
    final isCompleted = statusText.toLowerCase() == 'completed';

    return Stack(
      children: [
        Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            title: const Text('Task Details'),
            actionsIconTheme: const IconThemeData(
              color: Colors.white,
              size: 22,
            ),
            actions: [
              IconButton(
                onPressed: onEditTap ?? () {},
                icon: const Icon(Icons.edit_outlined, color: Colors.white),
              ),
              IconButton(
                onPressed: onDeleteTap ?? () {},
                icon: const Icon(
                  Icons.delete_outline_rounded,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.paddingMD),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Status & Priority Badges Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: isCompleted
                                      ? AppColors.statusCompletedBg
                                      : AppColors.statusPendingBg,
                                  borderRadius: BorderRadius.circular(
                                    AppConstants.radiusSM,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      isCompleted
                                          ? Icons.check_circle_outline_rounded
                                          : Icons.access_time_rounded,
                                      size: 15,
                                      color: isCompleted
                                          ? AppColors.statusCompletedText
                                          : AppColors.statusPendingText,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      statusText,
                                      style: AppTextStyles.badgeText.copyWith(
                                        color: isCompleted
                                            ? AppColors.statusCompletedText
                                            : AppColors.statusPendingText,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              PriorityBadge(
                                label: priority,
                                isSolid: priority.toLowerCase() == 'high',
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),

                          // Task Title
                          Text(
                            title,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimary,
                              height: 1.2,
                              letterSpacing: -0.4,
                            ),
                          ),
                          const SizedBox(height: 14),

                          // Task Description
                          Text(
                            description,
                            style: const TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textSecondary,
                              height: 1.45,
                            ),
                          ),
                          const SizedBox(height: 22),

                          // Due Date Row
                          Row(
                            children: [
                              const Icon(
                                Icons.calendar_today_outlined,
                                size: 18,
                                color: AppColors.textSecondary,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                dueDateText,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),

                          // Created Date Row
                          Row(
                            children: [
                              const Icon(
                                Icons.calendar_today_outlined,
                                size: 18,
                                color: AppColors.textSecondary,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                createdDateText,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Bottom Full-Width Button
                  ElevatedButton(
                    onPressed: onActionButtonTap ?? () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(
                        double.infinity,
                        AppConstants.buttonHeight,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppConstants.radiusMD,
                        ),
                      ),
                    ),
                    child: Text(
                      buttonText,
                      style: AppTextStyles.buttonText,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (showNotificationBanner)
          Positioned(
            top: 6,
            left: 0,
            right: 0,
            child: FcmNotificationBanner(
              onTap: onBannerTap,
              onExpandTap: onBannerExpandTap,
            ),
          ),
      ],
    );
  }
}
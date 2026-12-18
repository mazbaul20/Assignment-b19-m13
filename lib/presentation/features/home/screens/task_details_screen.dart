import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../data/models/task_model.dart';
import '../../../providers/task_provider.dart';
import '../widget/fcm_notification_banner.dart';
import '../widget/priority_badge.dart';
import 'package:intl/intl.dart';

class TaskDetailsScreen extends StatelessWidget {
  const TaskDetailsScreen({
    super.key,
    required this.taskId,
    this.initialTask,
    this.showNotificationBanner = false,
    this.onEditTap,
    this.onDeleteTap,
    this.onBannerTap,
    this.onBannerExpandTap,
  });

  final String taskId;
  final TaskModel? initialTask;
  final bool showNotificationBanner;
  final void Function(TaskModel task)? onEditTap;
  final void Function(TaskModel task)? onDeleteTap;
  final VoidCallback? onBannerTap;
  final VoidCallback? onBannerExpandTap;

  String _formatDueDate(DateTime? date) {
    if (date == null) return 'Due: Not set';
    return 'Due: ${DateFormat('MMM d, y, h:mm a').format(date)}';
  }

  String _formatCreatedDate(DateTime? date) {
    if (date == null) return 'Created: Not available';
    return 'Created: ${DateFormat('MMM d, y').format(date)}';
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<TaskProvider>();

    return StreamBuilder<TaskModel?>(
      stream: provider.taskStream(taskId),
      initialData: initialTask,
      builder: (context, snapshot) {
        final task = snapshot.data;

        if (snapshot.connectionState == ConnectionState.waiting &&
            task == null) {
          return const Scaffold(
            backgroundColor: Colors.white,
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (task == null) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(title: const Text('Task Details')),
            body: const Center(child: Text('Task not found.')),
          );
        }

        final isCompleted = task.isCompleted;
        final statusText = isCompleted
            ? AppConstants.filterCompleted
            : AppConstants.filterPending;
        final buttonText = isCompleted
            ? 'Mark as Pending'
            : 'Mark as Completed';
        final descriptionText = task.description.trim().isNotEmpty
            ? task.description
            : 'No description added.';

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
                    onPressed: () => onEditTap?.call(task),
                    icon: const Icon(Icons.edit_outlined, color: Colors.white),
                  ),
                  IconButton(
                    onPressed: () => onDeleteTap?.call(task),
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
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
                                              ? Icons
                                                    .check_circle_outline_rounded
                                              : Icons.access_time_rounded,
                                          size: 15,
                                          color: isCompleted
                                              ? AppColors.statusCompletedText
                                              : AppColors.statusPendingText,
                                        ),
                                        const SizedBox(width: 5),
                                        Text(
                                          statusText,
                                          style: AppTextStyles.badgeText
                                              .copyWith(
                                                color: isCompleted
                                                    ? AppColors
                                                          .statusCompletedText
                                                    : AppColors
                                                          .statusPendingText,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  PriorityBadge(
                                    label: task.priority,
                                    isSolid:
                                        task.priority.toLowerCase() == 'high',
                                  ),
                                ],
                              ),
                              const SizedBox(height: 18),

                              // Task Title
                              Text(
                                task.title,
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
                                descriptionText,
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
                                    _formatDueDate(task.dueDate),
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
                                    _formatCreatedDate(task.createdAt),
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

                      ElevatedButton(
                        onPressed: () {
                          provider.toggleTaskCompleted(
                            task.id,
                            !task.isCompleted,
                          );
                        },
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
      },
    );
  }
}

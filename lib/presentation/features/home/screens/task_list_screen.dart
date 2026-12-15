import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../widget/fcm_notification_banner.dart';
import '../widget/task_card.dart';

class TaskListScreen extends StatelessWidget {
  const TaskListScreen({
    super.key,
    this.selectedFilter = AppConstants.filterAll,
    this.onFilterTap,
    this.onAddTaskTap,
  });

  final String selectedFilter;
  final ValueChanged<String>? onFilterTap;
  final VoidCallback? onAddTaskTap;

  @override
  Widget build(BuildContext context) {
    const filters = [
      AppConstants.filterAll,
      AppConstants.filterPending,
      AppConstants.filterCompleted,
    ];
    final showBanner = false;

    return Stack(
      children: [
        Scaffold(
          backgroundColor: AppColors.scaffoldBackground,
          appBar: AppBar(
            title: const Text('My Tasks'),
            actions: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_none_rounded),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.logout_rounded),
              ),
            ],
          ),
          body: Column(
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(
                  AppConstants.paddingMD,
                  AppConstants.paddingMD,
                  AppConstants.paddingMD,
                  10,
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search tasks...',
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.paddingMD,
                  vertical: 6,
                ),
                child: Row(
                  children: filters.map((filter) {
                    final isSelected = selectedFilter == filter;
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: GestureDetector(
                        onTap: () => onFilterTap?.call(filter),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color:
                            isSelected ? AppColors.primary : AppColors.surface,
                            borderRadius:
                            BorderRadius.circular(AppConstants.radiusFull),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.border,
                            ),
                          ),
                          child: Text(
                            filter,
                            style: AppTextStyles.badgeText.copyWith(
                              fontSize: 13,
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(
                    AppConstants.paddingMD,
                    10,
                    AppConstants.paddingMD,
                    96,
                  ),
                  children: const [
                    TaskCard(
                      title: 'Update Project Documentation',
                      priority: AppConstants.priorityLow,
                      dueDateText: 'Dec 15, 2026',
                      isCompleted: true,
                      isSolidBadge: false,
                    ),
                    SizedBox(height: 12),
                    TaskCard(
                      title: 'Complete Flutter Assignment',
                      priority: AppConstants.priorityHigh,
                      dueDateText: 'Today, 5:00 PM',
                      isCompleted: false,
                      isSolidBadge: true,
                    ),
                    SizedBox(height: 12),
                    TaskCard(
                      title: 'Design Push Notification Flow',
                      priority: AppConstants.priorityMedium,
                      dueDateText: 'Dec 13, 2026',
                      isCompleted: false,
                      isSolidBadge: false,
                    ),
                  ],
                ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: onAddTaskTap,
            icon: const Icon(Icons.add_rounded),
            label: const Text(
              'New Task',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ),
        if(showBanner)
          const Positioned(
            top: 6,
            left: 0,
            right: 0,
            child: FcmNotificationBanner(),
          ),
      ],
    );
  }
}
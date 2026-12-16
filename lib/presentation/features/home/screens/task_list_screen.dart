import 'dart:ui';

import 'package:assignment_b19_m13/presentation/features/auth/sign_in_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/task_provider.dart';
import '../widget/fcm_notification_banner.dart';
import '../widget/task_card.dart';
import 'add_edit_task_screen.dart';

class TaskListScreen extends StatelessWidget {
  const TaskListScreen({
    super.key,
    this.selectedFilter = AppConstants.filterAll,
    this.onFilterTap,
  });

  final String selectedFilter;
  final ValueChanged<String>? onFilterTap;

  Future<void> _onLogout(BuildContext context) async {
    final auth = context.read<AppAuthProvider>();
    final ok = await auth.logout();

    if (!context.mounted) return;

    if (ok) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => SignInScreen()),
        (route) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(auth.errorMessage ?? 'Failed to log out.')),
      );
    }
  } //end method

  Future<void> _onAddTaskTap(BuildContext context) async {
    final isCreated = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddEditTaskScreen()),
    );

    if (!context.mounted) return;
    context.read<TaskProvider>().resetForm();

    if (isCreated == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Task created successfully!')),
      );
    }
  } //end method

  @override
  Widget build(BuildContext context) {
    const filters = [
      AppConstants.filterAll,
      AppConstants.filterPending,
      AppConstants.filterCompleted,
    ];
    final showBanner = false;
    final isLoading = context.watch<AppAuthProvider>().isLoading;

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
                onPressed: () => _onLogout(context),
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
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.surface,
                            borderRadius: BorderRadius.circular(
                              AppConstants.radiusFull,
                            ),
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
            onPressed: ()=>_onAddTaskTap(context),
            icon: const Icon(Icons.add_rounded),
            label: const Text(
              'New Task',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ),
        if (showBanner)
          const Positioned(
            top: 6,
            left: 0,
            right: 0,
            child: FcmNotificationBanner(),
          ),
        if (isLoading)
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
              child: Container(
                color: Colors.black26,
                child: const Center(child: CircularProgressIndicator()),
              ),
            ),
          ),
      ],
    );
  }
}

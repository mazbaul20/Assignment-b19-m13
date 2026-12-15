import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_text_styles.dart';

class AddEditTaskForm extends StatelessWidget {
  const AddEditTaskForm({
    super.key,
    this.titleController,
    this.descriptionController,
    this.dueDateController,
    this.selectedPriority = AppConstants.priorityHigh,
    this.submitText = 'Save Task',
    this.onPriorityChanged,
    this.onPickDate,
    this.onSubmit,
  });

  final TextEditingController? titleController;
  final TextEditingController? descriptionController;
  final TextEditingController? dueDateController;
  final String selectedPriority;
  final String submitText;
  final ValueChanged<String>? onPriorityChanged;
  final VoidCallback? onPickDate;
  final VoidCallback? onSubmit;

  Color _priorityColor(String priority) {
    switch (priority) {
      case AppConstants.priorityHigh:
        return AppColors.priorityHigh;
      case AppConstants.priorityMedium:
        return AppColors.priorityMedium;
      default:
        return AppColors.priorityLow;
    }
  }

  @override
  Widget build(BuildContext context) {
    const priorities = [
      AppConstants.priorityLow,
      AppConstants.priorityMedium,
      AppConstants.priorityHigh,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Task Title', style: AppTextStyles.inputLabel),
        const SizedBox(height: 8),
        TextFormField(
          controller: titleController,
          decoration: const InputDecoration(
            hintText: 'Complete Flutter Assignment',
          ),
        ),
        const SizedBox(height: 18),
        const Text('Description', style: AppTextStyles.inputLabel),
        const SizedBox(height: 8),
        TextFormField(
          controller: descriptionController,
          maxLines: 4,
          decoration: const InputDecoration(
            hintText: 'Description',
            alignLabelWithHint: true,
          ),
        ),
        const SizedBox(height: 18),
        const Text('Due Date', style: AppTextStyles.inputLabel),
        const SizedBox(height: 8),
        TextFormField(
          controller: dueDateController,
          readOnly: true,
          onTap: onPickDate,
          decoration: InputDecoration(
            hintText: 'Dec 15, 2026',
            suffixIcon: IconButton(
              onPressed: onPickDate,
              icon: const Icon(
                Icons.calendar_today_outlined,
                color: AppColors.textSecondary,
                size: 20,
              ),
            ),
          ),
        ),
        const SizedBox(height: 18),
        const Text('Priority', style: AppTextStyles.inputLabel),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppConstants.radiusMD),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: List.generate(priorities.length, (index) {
              final item = priorities[index];
              final isSelected = selectedPriority == item;

              return Expanded(
                child: GestureDetector(
                  onTap: () => onPriorityChanged?.call(item),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color:
                      isSelected ? _priorityColor(item) : Colors.transparent,
                      borderRadius: BorderRadius.horizontal(
                        left: index == 0
                            ? const Radius.circular(AppConstants.radiusMD - 1)
                            : Radius.zero,
                        right: index == priorities.length - 1
                            ? const Radius.circular(AppConstants.radiusMD - 1)
                            : Radius.zero,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      item,
                      style: AppTextStyles.badgeText.copyWith(
                        fontSize: 13,
                        color:
                        isSelected ? Colors.white : AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
        const SizedBox(height: 36),
        ElevatedButton(
          onPressed: onSubmit,
          child: Text(submitText),
        ),
      ],
    );
  }
}
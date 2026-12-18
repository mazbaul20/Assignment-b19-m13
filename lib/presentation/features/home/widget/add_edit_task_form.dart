import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../data/models/task_model.dart';
import '../../../providers/task_provider.dart';

class AddEditTaskForm extends StatefulWidget {
  const AddEditTaskForm({super.key, this.submitText = 'Save Task', this.task});

  final TaskModel? task;
  final String submitText;

  @override
  State<AddEditTaskForm> createState() => _AddEditTaskFormState();
}

class _AddEditTaskFormState extends State<AddEditTaskForm> {
  final _formKey = GlobalKey<FormState>();
  final _dueDateController = TextEditingController();

  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;

  bool get isEditing => widget.task != null;

  String _formatDateForInput(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  @override
  void initState() {
    super.initState();
    final task = widget.task;

    _titleController = TextEditingController(text: task?.title ?? '');
    _descriptionController = TextEditingController(
      text: task?.description ?? '',
    );

    if (task?.dueDate != null) {
      _dueDateController.text = _formatDateForInput(task!.dueDate!);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final taskProvider = context.read<TaskProvider>();

      if (task != null) {
        taskProvider.setPriority(task.priority);
        if (task.dueDate != null) {
          taskProvider.setDueDate(task.dueDate!);
        }
      } else {
        taskProvider.setPriority(AppConstants.priorityMedium);
      }
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _dueDateController.dispose();
    super.dispose();
  }

  Future<void> _pickDate(BuildContext context) async {
    final taskProvider = context.read<TaskProvider>();
    final now = DateTime.now();
    DateTime tempDate =
        taskProvider.selectedDate ?? widget.task?.dueDate ?? now;

    final picked = await showDialog<DateTime>(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CalendarDatePicker(
                  initialDate: tempDate,
                  firstDate: DateTime(now.year - 1),
                  lastDate: DateTime(now.year + 10),
                  onDateChanged: (selectedDate) {
                    if (DateUtils.isSameDay(tempDate, selectedDate)) {
                      Navigator.pop(dialogContext, selectedDate);
                    } else {
                      tempDate = selectedDate;
                    }
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, tempDate),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );

    if (picked == null || !context.mounted) return;

    taskProvider.setDueDate(picked);
    _dueDateController.text = _formatDateForInput(picked);
  }

  Future<void> _handleSubmit(BuildContext context) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final userId = FirebaseAuth.instance.currentUser?.uid ?? '';
    if (userId.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please sign in first.')));
      return;
    }

    final taskProvider = context.read<TaskProvider>();

    bool ok;
    if (isEditing) {
      final oldTask = widget.task!;
      final updatedTask = TaskModel(
        id: oldTask.id,
        userId: oldTask.userId,
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        dueDate: taskProvider.selectedDate ?? oldTask.dueDate,
        priority: taskProvider.selectedPriority,
        isCompleted: oldTask.isCompleted,
        createdAt: oldTask.createdAt,
      );

      ok = await taskProvider.updateTask(updatedTask);
    } else {
      final newTask = TaskModel(
        id: '',
        userId: userId,
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        dueDate: taskProvider.selectedDate,
        priority: taskProvider.selectedPriority,
        isCompleted: false,
        createdAt: DateTime.now(),
      );

      ok = await taskProvider.createTask(newTask);
    }

    if (!context.mounted) return;

    if (ok) {
      _titleController.clear();
      _descriptionController.clear();
      _dueDateController.clear();
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(taskProvider.errorMessage ?? 'Failed to save task.'),
        ),
      );
    }
  }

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
    final taskProvider = context.watch<TaskProvider>();
    final isSaving = taskProvider.isLoading;
    final selectedPriority = taskProvider.selectedPriority;

    const priorities = [
      AppConstants.priorityLow,
      AppConstants.priorityMedium,
      AppConstants.priorityHigh,
    ];

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Task Title', style: AppTextStyles.inputLabel),
          const SizedBox(height: 8),
          TextFormField(
            controller: _titleController,
            decoration: const InputDecoration(
              hintText: 'Complete Flutter Assignment',
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter a task title';
              }
              return null;
            },
          ),
          const SizedBox(height: 18),
          const Text('Description', style: AppTextStyles.inputLabel),
          const SizedBox(height: 8),
          TextFormField(
            controller: _descriptionController,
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
            controller: _dueDateController,
            readOnly: true,
            onTap: () => _pickDate(context),
            decoration: InputDecoration(
              hintText: 'Dec 15, 2026',
              suffixIcon: IconButton(
                onPressed: () => _pickDate(context),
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
                    onTap: () => taskProvider.setPriority(item),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? _priorityColor(item)
                            : Colors.transparent,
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
                          color: isSelected
                              ? Colors.white
                              : AppColors.textSecondary,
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
            onPressed: isSaving ? null : () => _handleSubmit(context),
            child: Text(isSaving ? 'Saving...' : widget.submitText),
          ),
        ],
      ),
    );
  }
}

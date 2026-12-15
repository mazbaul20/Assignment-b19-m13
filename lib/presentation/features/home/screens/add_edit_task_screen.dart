import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../widget/add_edit_task_form.dart';

class AddEditTaskScreen extends StatelessWidget {
  const AddEditTaskScreen({
    super.key,
    // this.appBarTitle = 'Add New Task',
    // this.submitText = 'Save Task',
    this.appBarTitle = 'Edit Task',
    this.submitText = 'Update Task',
  });

  final String appBarTitle;
  final String submitText;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: Text(appBarTitle),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.paddingMD),
          child: AddEditTaskForm(submitText: submitText),
        ),
      ),
    );
  }
}

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../providers/task_provider.dart';
import '../widget/add_edit_task_form.dart';

class AddEditTaskScreen extends StatelessWidget {
  const AddEditTaskScreen({
    super.key,
    this.appBarTitle = 'Add Task',
    this.submitText = 'Save Task',
  });

  final String appBarTitle;
  final String submitText;

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<TaskProvider>().isLoading;
    return Stack(
      children: [
        Scaffold(
          backgroundColor: AppColors.scaffoldBackground,
          appBar: AppBar(title: Text(appBarTitle)),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppConstants.paddingMD),
              child: AddEditTaskForm(submitText: submitText),
            ),
          ),
        ),

        if (isLoading)
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
            child: Container(
              color: Colors.black26,
              alignment: Alignment.center,
              child: const CircularProgressIndicator(),
            ),
          ),
      ],
    );
  }
}

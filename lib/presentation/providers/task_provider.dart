import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../data/models/task_model.dart';
import '../../data/services/notification_service.dart';
import '../../data/services/task_service.dart';

class TaskProvider extends ChangeNotifier {
  final TaskService _taskService = TaskService();

  bool _isLoading = false;
  String? _errorMessage;
  DateTime? _selectedDate;
  String _selectedPriority = 'Medium';

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  DateTime? get selectedDate => _selectedDate;
  String get selectedPriority => _selectedPriority;

  void setPriority(String priority) {
    _selectedPriority = priority;
    notifyListeners();
  }

  void setDueDate(DateTime? date) {
    _selectedDate = date;
    notifyListeners();
  }

  void resetForm() {
    _selectedDate = null;
    _selectedPriority = 'Medium';
    notifyListeners();
  }

  Future<bool> createTask(TaskModel task) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // await Future.delayed(const Duration(seconds: 2));
      await _taskService.addTask(task);
      resetForm();
      await NotificationService.instance.showLocalNotification(
        id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
        title: 'New Task',
        body: 'You have a new task: ${task.title}',
        payload: task.id,
      );
      return true;
    } catch (_) {
      _errorMessage = 'Failed to create task. Please try again.';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  } //end method

  Stream<List<TaskModel>> get tasksStream => _taskService.getTasksStream();

  Future<void> toggleTaskCompleted(String taskId, bool isCompleted) async {
    try {
      await _taskService.toggleTaskCompleted(taskId, isCompleted);
    } catch (e) {
      debugPrint('Error toggling task status: $e');
    }
  } //end method

  String _selectedFilter = AppConstants.filterAll;
  String get selectedFilter => _selectedFilter;

  void setFilter(String filter) {
    if (_selectedFilter == filter) return;
    _selectedFilter = filter;
    notifyListeners();
  } //end method

  Stream<TaskModel?> taskStream(String taskId) {
    return _taskService.watchTaskById(taskId);
  } //end method

  Future<bool> updateTask(TaskModel task) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _taskService.updateTask(task);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to update task: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  } //end method

  Future<bool> deleteTask(String taskId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _taskService.deleteTask(taskId);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to delete task: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  } //end method
}

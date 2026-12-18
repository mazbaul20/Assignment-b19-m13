import 'package:cloud_firestore/cloud_firestore.dart';

class TaskModel {
  final String id;
  final String userId;
  final String title;
  final String description;
  final DateTime? dueDate;
  final String priority;
  final bool isCompleted;
  final DateTime? createdAt;

  TaskModel({
    required this.id,
    required this.userId,
    required this.title,
    this.description = '',
    this.dueDate,
    this.priority = 'Medium',
    this.isCompleted = false,
    this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'title': title,
      'description': description,
      'dueDate': dueDate != null ? Timestamp.fromDate(dueDate!) : null,
      'priority': priority,
      'isCompleted': isCompleted,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
    };
  }

  factory TaskModel.fromMap(String id, Map<String, dynamic> map) {
    final rawDate = map['dueDate'];
    final rawCreatedAt = map['createdAt'];
    return TaskModel(
      id: id,
      userId: map['userId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      dueDate: rawDate is Timestamp ? rawDate.toDate() : null,
      priority: map['priority'] ?? 'Medium',
      isCompleted: map['isCompleted'] ?? false,
      createdAt: rawCreatedAt is Timestamp ? rawCreatedAt.toDate() : null,
    );
  }
}

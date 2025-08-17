import 'package:hive/hive.dart';
import 'package:task_manager/data/models/task_priority.dart';

part 'tasks.g.dart';

@HiveType(typeId: 0)
class Tasks extends HiveObject {
  @HiveField(0)
  int? id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  TaskPriority priority;

  @HiveField(4)
  bool isCompleted;

  Tasks({
    this.id,
    required this.title,
    required this.description,
    required this.priority,
    required this.isCompleted,
  });

  Tasks copyWith({
    int? id,
    String? title,
    String? description,
    TaskPriority? priority,
    bool? isCompleted,
  }) {
    return Tasks(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

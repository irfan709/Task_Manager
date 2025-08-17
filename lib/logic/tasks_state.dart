import 'package:flutter/foundation.dart';
import 'package:task_manager/data/models/tasks.dart';

@immutable
sealed class TasksState {
  const TasksState();
}

final class TasksInitial extends TasksState {
  const TasksInitial();
}

final class TasksLoading extends TasksState {
  const TasksLoading();
}

final class TasksLoaded extends TasksState {
  final List<Tasks> tasks;

  const TasksLoaded({required this.tasks});
}

final class TasksError extends TasksState {
  final String error;

  const TasksError({required this.error});
}

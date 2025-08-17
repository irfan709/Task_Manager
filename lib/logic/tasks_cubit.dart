import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:task_manager/data/models/tasks.dart';
import 'package:task_manager/logic/tasks_state.dart';

class TasksCubit extends Cubit<TasksState> {
  final Box<Tasks> _tasks = Hive.box<Tasks>('tasks');
  late final StreamSubscription<BoxEvent> _hiveListener;

  TasksCubit() : super(const TasksInitial()) {
    _hiveListener = _tasks.watch().listen((event) {
      _emitLoadedState();
    });
    _emitLoadedState();
  }

  Future<void> addTask(Tasks task) async {
    try {
      await _tasks.add(task);
    } catch (e) {
      emit(TasksError(error: e.toString()));
    }
  }

  Future<void> updateTask(int key, Tasks task) async {
    try {
      await _tasks.put(key, task);
    } catch (e) {
      emit(TasksError(error: e.toString()));
    }
  }

  Future<void> deleteTask(int key) async {
    try {
      await _tasks.delete(key);
    } catch (e) {
      emit(TasksError(error: e.toString()));
    }
  }

  void _emitLoadedState() {
    emit(const TasksLoading());
    Future.microtask(() {
      final tasks = _tasks.values.toList(growable: false);
      emit(TasksLoaded(tasks: tasks));
    });
  }

  @override
  Future<void> close() {
    _hiveListener.cancel();
    return super.close();
  }
}

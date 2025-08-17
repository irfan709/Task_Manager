import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager/data/models/task_priority.dart';
import 'package:task_manager/screens/edit_tasks.dart';
import '../logic/tasks_cubit.dart';
import '../logic/tasks_state.dart';

class AllTasksScreen extends StatelessWidget {
  const AllTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TasksCubit, TasksState>(
      builder: (context, state) {
        if (state is TasksLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is TasksError) {
          return Center(child: Text(state.error));
        } else if (state is TasksLoaded) {
          final tasks = state.tasks;
          if (tasks.isEmpty) {
            return const Center(child: Text('No tasks available.'));
          }
          return ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            itemCount: tasks.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final task = tasks[index];
              return Card(
                color: task.priority.color,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ListTile(
                  leading: Checkbox(
                    value: task.isCompleted,
                    onChanged: (value) async {
                      final updatedTask = task.copyWith(
                        isCompleted: value ?? false,
                      );
                      await context.read<TasksCubit>().updateTask(
                        task.key,
                        updatedTask,
                      );
                    },
                  ),
                  title: Text(task.title),
                  subtitle: Text(task.description),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () async {
                      final confirmed = await _confirmDelete(context);
                      if (confirmed && context.mounted) {
                        await context.read<TasksCubit>().deleteTask(task.key);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Task deleted successfully"),
                            ),
                          );
                        }
                      }
                    },
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EditTasksScreen(task: task),
                      ),
                    );
                  },
                  onLongPress: () async {
                    final confirmed = await _confirmDelete(context);
                    if (confirmed && context.mounted) {
                      await context.read<TasksCubit>().deleteTask(task.key);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Task deleted successfully"),
                          ),
                        );
                      }
                    }
                  },
                ),
              );
            },
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Future<bool> _confirmDelete(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text("Delete Task?"),
            content: const Text("Are you sure you want to delete this task?"),
            actions: [
              TextButton(
                child: const Text("Cancel"),
                onPressed: () => Navigator.pop(context, false),
              ),
              TextButton(
                child: const Text(
                  "Delete",
                  style: TextStyle(color: Colors.red),
                ),
                onPressed: () => Navigator.pop(context, true),
              ),
            ],
          ),
    );
    return result ?? false;
  }
}

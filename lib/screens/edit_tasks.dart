import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager/data/models/task_priority.dart';
import 'package:task_manager/data/models/tasks.dart';
import 'package:task_manager/logic/tasks_cubit.dart';

class EditTasksScreen extends StatefulWidget {
  final Tasks? task;

  const EditTasksScreen({super.key, this.task});

  @override
  State<EditTasksScreen> createState() => _EditTasksScreenState();
}

class _EditTasksScreenState extends State<EditTasksScreen> {
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late String _priority;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task?.title ?? '');
    _descriptionController = TextEditingController(
      text: widget.task?.description ?? '',
    );
    _priority = widget.task?.priority.label ?? TaskPriority.low.label;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _saveTask() async {
    final title = _titleController.text.trim();
    final description = _descriptionController.text.trim();
    final selectedPriority = TaskPriority.values.firstWhere(
      (p) => p.label == _priority,
      orElse: () => TaskPriority.low,
    );

    if (widget.task == null) {
      final newTask = Tasks(
        title: title,
        description: description,
        priority: selectedPriority,
        isCompleted: false,
      );
      await context.read<TasksCubit>().addTask(newTask);
    } else {
      final updatedTask = widget.task!.copyWith(
        title: title,
        description: description,
        priority: selectedPriority,
        isCompleted: widget.task!.isCompleted,
      );
      await context.read<TasksCubit>().updateTask(
        widget.task!.key,
        updatedTask,
      );
    }

    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final verticalSpacing = size.height * 0.02;
    final horizontalSpacing = size.width * 0.8;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.task == null ? "New Task" : "Edit Task"),
        actions: [
          IconButton(onPressed: _saveTask, icon: const Icon(Icons.save)),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                SizedBox(
                  width: horizontalSpacing,
                  child: TextField(
                    controller: _titleController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Title",
                    ),
                  ),
                ),
                SizedBox(height: verticalSpacing),
                SizedBox(
                  width: horizontalSpacing,
                  height: size.height * 0.3,
                  child: TextField(
                    controller: _descriptionController,
                    expands: true,
                    maxLines: null,
                    minLines: null,
                    textAlignVertical: TextAlignVertical.top,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Description",
                      alignLabelWithHint: true,
                    ),
                  ),
                ),
                SizedBox(height: verticalSpacing),
                SizedBox(
                  width: horizontalSpacing,
                  child: DropdownButtonFormField<String>(
                    value: _priority,
                    decoration: InputDecoration(
                      labelText: "Priority",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    items:
                        TaskPriority.values.map((priority) {
                          return DropdownMenuItem<String>(
                            value: priority.label,
                            child: Text(priority.label),
                          );
                        }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _priority = value ?? TaskPriority.low.label;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

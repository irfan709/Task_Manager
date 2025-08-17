import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager/logic/theme_cubit.dart';
import 'package:task_manager/screens/all_tasks.dart';
import 'package:task_manager/screens/completed_tasks.dart';
import 'package:task_manager/screens/edit_tasks.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TabController(length: 2, vsync: this, initialIndex: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.watch<ThemeCubit>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
        actions: [
          Switch(
            value: themeCubit.state.isDark,
            onChanged: (_) => context.read<ThemeCubit>().toggleTheme(),
          ),
        ],
        bottom: TabBar(
          controller: _controller,
          indicatorWeight: 3,
          indicatorColor: Colors.blue,
          tabs: const [Tab(text: "All"), Tab(text: "Completed")],
        ),
      ),
      body: TabBarView(
        controller: _controller,
        children: const [AllTasksScreen(), CompletedTasksScreen()],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const EditTasksScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:todo_smart/task.dart';
import 'package:todo_smart/task_library.dart';

class TasksHistoryScreen extends StatelessWidget {
  final List<Task> tasks;
  final List<TaskLibrary> libraries;

  const TasksHistoryScreen({
    super.key,
    required this.tasks,
    required this.libraries,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final completedTasks = tasks.where((task) => task.isCompleted).toList();
    final deletedTasks = tasks.where((task) => !task.isCompleted).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasks History'),
      ),
      body: ListView(
        children: [
          _buildTaskList(context, 'Completed Tasks', completedTasks, theme),
          _buildTaskList(context, 'Deleted Tasks', deletedTasks, theme),
        ],
      ),
    );
  }

  Widget _buildTaskList(
      BuildContext context, String title, List<Task> taskList, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            title,
            style: theme.textTheme.titleLarge,
          ),
        ),
        if (taskList.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text('No tasks to show.'),
          )
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: taskList.length,
            itemBuilder: (context, index) {
              final task = taskList[index];
              final library = libraries.firstWhere(
                (lib) => lib.id == task.libraryId,
                orElse: () =>
                    TaskLibrary(id: '', name: 'Unknown Library'),
              );

              return Card(
                margin: const EdgeInsets.symmetric(
                    horizontal: 16.0, vertical: 8.0),
                elevation: 4,
                child: ListTile(
                  title: Text(task.title),
                  subtitle: Text(
                    'Duration: ${task.time} - Library: ${library.name} - XP: ${task.xp}',
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}

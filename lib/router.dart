
import 'dart:convert';

import 'package:go_router/go_router.dart';
import 'package:todo_smart/achievements_screen.dart';
import 'package:todo_smart/countdown_screen.dart';
import 'package:todo_smart/leaderboard_screen.dart';
import 'package:todo_smart/library_detail_screen.dart';
import 'package:todo_smart/library_management_screen.dart';
import 'package:todo_smart/main.dart';
import 'package:todo_smart/settings_screen.dart';
import 'package:todo_smart/tasks_history_screen.dart';
import 'package:todo_smart/task.dart';
import 'package:todo_smart/task_library.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const MyHomePage(),
    ),
    GoRoute(
      path: '/countdown',
      builder: (context, state) {
        final taskJson = state.uri.queryParameters['task'];
        final libraryJson = state.uri.queryParameters['library'];

        final task = taskJson != null
            ? Task.fromJson(jsonDecode(taskJson))
            : Task(
                id: 'default',
                title: 'Default Task',
                xp: 0,
                time: '25 min',
              );
        final library = libraryJson != null
            ? TaskLibrary.fromJson(jsonDecode(libraryJson))
            : null;

        return CountdownScreen(
          task: task,
          library: library,
        );
      },
    ),
    GoRoute(
      path: '/leaderboard',
      builder: (context, state) {
        final users = (state.extra as List<User>?) ?? [];
        return LeaderboardScreen(users: users);
      },
    ),
    GoRoute(
      path: '/achievements',
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>? ?? {};
        final completedTasks = extra['completedTasks'] as int? ?? 0;
        final totalXp = extra['totalXp'] as int? ?? 0;
        return AchievementsScreen(
          completedTasks: completedTasks,
          totalXp: totalXp,
        );
      },
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      path: '/library_management',
      builder: (context, state) => const LibraryManagementScreen(),
    ),
    GoRoute(
      path: '/library_detail',
      builder: (context, state) {
        final library = state.extra as TaskLibrary?;
        if (library == null) {
          return const MyHomePage();
        }
        return LibraryDetailScreen(library: library);
      },
    ),
    GoRoute(
      path: '/tasks_history',
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        final tasks = extra?['tasks'] as List<Task>? ?? [];
        final libraries = extra?['libraries'] as List<TaskLibrary>? ?? [];
        return TasksHistoryScreen(
          tasks: tasks,
          libraries: libraries,
        );
      },
    ),
  ],
);

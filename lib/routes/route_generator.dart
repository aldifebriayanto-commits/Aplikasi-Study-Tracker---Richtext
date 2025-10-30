import 'package:flutter/material.dart';
import '../features/auth/screens/splash_screen.dart';
import '../features/auth/screens/task_list_screen.dart';
import '../features/auth/screens/task_detail_screen.dart';
import '../features/tasks/models/task_model.dart';
import 'app_routes.dart';

/// Route generator untuk handle navigation
///
/// CATATAN: Routes ditambahkan progressively seiring tutorial
/// - P4-5: splash, task list, task detail
/// - P6: add task, edit task (dengan form validation)
/// - P9: login, register (dengan authentication)
class RouteGenerator {
  RouteGenerator._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
        );

      case AppRoutes.taskList:
        return MaterialPageRoute(
          builder: (_) => const TaskListScreen(),
        );

      case AppRoutes.taskDetail:
        final task = settings.arguments as TaskModel;
        return MaterialPageRoute(
          builder: (_) => TaskDetailScreen(task: task),
        );

    // TODO P6: Add form routes (add task, edit task)
    // TODO P9: Add authentication routes (login, register)

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
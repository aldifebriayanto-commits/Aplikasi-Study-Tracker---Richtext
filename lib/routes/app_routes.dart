/// Route name constants untuk navigation
///
/// CATATAN: Routes ditambahkan progressively seiring tutorial
/// - P4-5: splash, task list, task detail
/// - P6: add task, edit task
/// - P9: login, register
/// - P13: dashboard, analytics
class AppRoutes {
  AppRoutes._();

  // ==================== P4-5 Routes ====================
  static const String splash = '/';
  static const String taskList = '/tasks';
  static const String taskDetail = '/task-detail';

// TODO P6: Add form routes
// static const String addTask = '/add-task';
// static const String editTask = '/edit-task';

// TODO P9: Add authentication routes
// static const String login = '/login';
// static const String register = '/register';

// TODO P13: Add dashboard routes
// static const String dashboard = '/dashboard';
// static const String analytics = '/analytics';
}
import 'package:flutter/material.dart';
import 'package:fieldnote/features/dashboard/presentation/dashboard_screen.dart';
import 'package:fieldnote/features/tasks/presentation/tasks_screen.dart';
import 'package:fieldnote/features/schedule/presentation/schedule_screen.dart';
import 'package:fieldnote/features/insights/presentation/insights_screen.dart';
import 'package:fieldnote/features/focus/presentation/focus_screen.dart';
import 'package:fieldnote/features/chat/presentation/chat_screen.dart';

class AppRouter {
  static const String dashboard = '/';
  static const String tasks = '/tasks';
  static const String schedule = '/schedule';
  static const String insights = '/insights';
  static const String focus = '/focus';
  static const String chat = '/chat';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardScreen());
      case tasks:
        return MaterialPageRoute(builder: (_) => const TasksScreen());
      case schedule:
        return MaterialPageRoute(builder: (_) => const ScheduleScreen());
      case insights:
        return MaterialPageRoute(builder: (_) => const InsightsScreen());
      case focus:
        return MaterialPageRoute(builder: (_) => const FocusScreen());
      case chat:
        return MaterialPageRoute(builder: (_) => const ChatScreen());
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

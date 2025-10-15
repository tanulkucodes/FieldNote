import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:fieldnote/features/tasks/presentation/providers/task_providers.dart';
import 'package:fieldnote/features/insights/presentation/providers/insights_providers.dart';

part 'dashboard_providers.g.dart';

class DashboardMetrics {
  final int completedToday;
  final int plannedToday;
  final double focusScore;
  final int focusHours;
  final int focusMinutes;

  DashboardMetrics({
    required this.completedToday,
    required this.plannedToday,
    required this.focusScore,
    required this.focusHours,
    required this.focusMinutes,
  });

  String get focusDuration {
    if (focusHours > 0) {
      return '${focusHours}h ${focusMinutes}m';
    }
    return '${focusMinutes}m';
  }
}

@riverpod
Future<DashboardMetrics> dashboardMetrics(DashboardMetricsRef ref) async {
  final todayStats = await ref.watch(todayStatsProvider.future);
  final score = await ref.watch(focusScoreProvider.future);
  final scheduledTasks = await ref.watch(scheduledTasksProvider.future);

  final focusHours = todayStats.focusMinutes ~/ 60;
  final focusMin = todayStats.focusMinutes % 60;

  return DashboardMetrics(
    completedToday: todayStats.completedCount,
    plannedToday: scheduledTasks.length,
    focusScore: score,
    focusHours: focusHours,
    focusMinutes: focusMin,
  );
}

@riverpod
Future<List<String>> dailyInsights(DailyInsightsRef ref) async {
  final insights = <String>[];
  
  final stats = await ref.watch(todayStatsProvider.future);
  final windows = await ref.watch(productiveTimeWindowsProvider.future);
  
  // Completion rate insight
  if (stats.completionRate > 0.8) {
    insights.add('素晴らしい！今日は${(stats.completionRate * 100).toInt()}%のタスクを完了しました。');
  } else if (stats.completionRate > 0.5) {
    insights.add('順調です。今日は${stats.completedCount}個のタスクを完了しました。');
  } else if (stats.totalCount > 0) {
    insights.add('もう少しです。残り${stats.totalCount - stats.completedCount}個のタスクがあります。');
  }

  // Productive time window
  if (windows.isNotEmpty) {
    final bestWindow = windows.first;
    insights.add(
      '午前${bestWindow.startHour}:00-${bestWindow.endHour}:00の間が最も生産的です。深い作業はこの時間帯に行いましょう。'
    );
  }

  // Focus time insight
  if (stats.focusMinutes > 180) {
    insights.add('今日は${stats.focusMinutes}分集中しました。素晴らしい集中力です！');
  } else if (stats.focusMinutes > 0) {
    insights.add('今日は${stats.focusMinutes}分集中しました。もう少し深い作業時間を確保しましょう。');
  }

  // Default insight if no data
  if (insights.isEmpty) {
    insights.add('今日も頑張りましょう！タスクを追加して始めましょう。');
  }

  return insights;
}

@riverpod
Future<String> motivationalQuote(MotivationalQuoteRef ref) async {
  final stats = await ref.watch(todayStatsProvider.future);
  
  final quotes = [
    '一歩ずつ前進しましょう。',
    '今日できることに集中しましょう。',
    '小さな進歩も進歩です。',
    '完璧を目指さず、完了を目指しましょう。',
    'あなたならできます！',
  ];

  if (stats.completionRate > 0.8) {
    return '素晴らしい一日でした！';
  } else if (stats.completionRate > 0.5) {
    return '順調です。この調子で！';
  }

  return quotes[DateTime.now().day % quotes.length];
}

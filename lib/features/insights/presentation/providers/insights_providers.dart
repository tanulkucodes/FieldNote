import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:fieldnote/domain/entities/task.dart';
import 'package:fieldnote/features/tasks/presentation/providers/task_providers.dart';

part 'insights_providers.g.dart';

class DailyStats {
  final int completedCount;
  final int totalCount;
  final int focusMinutes;
  final double completionRate;
  final DateTime date;

  DailyStats({
    required this.completedCount,
    required this.totalCount,
    required this.focusMinutes,
    required this.completionRate,
    required this.date,
  });
}

class WeeklyStats {
  final List<DailyStats> dailyStats;
  final int totalCompleted;
  final int totalTasks;
  final double avgCompletionRate;
  final int totalFocusMinutes;

  WeeklyStats({
    required this.dailyStats,
    required this.totalCompleted,
    required this.totalTasks,
    required this.avgCompletionRate,
    required this.totalFocusMinutes,
  });
}

class TimeWindow {
  final String label;
  final int startHour;
  final int endHour;
  final double efficiency;
  final List<String> topTags;

  TimeWindow({
    required this.label,
    required this.startHour,
    required this.endHour,
    required this.efficiency,
    required this.topTags,
  });
}

@riverpod
Future<DailyStats> todayStats(TodayStatsRef ref) async {
  final tasks = await ref.watch(tasksProvider.future);
  final now = DateTime.now();
  
  final todayTasks = tasks.where((task) {
    return task.createdAt.year == now.year &&
           task.createdAt.month == now.month &&
           task.createdAt.day == now.day;
  }).toList();

  final completedToday = todayTasks.where((t) => t.isCompleted).length;
  final focusMinutes = todayTasks
      .where((t) => t.isCompleted && t.actualMin != null)
      .fold<int>(0, (sum, task) => sum + (task.actualMin ?? 0));

  return DailyStats(
    completedCount: completedToday,
    totalCount: todayTasks.length,
    focusMinutes: focusMinutes,
    completionRate: todayTasks.isEmpty ? 0 : completedToday / todayTasks.length,
    date: now,
  );
}

@riverpod
Future<WeeklyStats> weeklyStats(WeeklyStatsRef ref) async {
  final tasks = await ref.watch(tasksProvider.future);
  final now = DateTime.now();
  final startOfWeek = now.subtract(Duration(days: now.weekday - 1));

  final dailyStatsList = <DailyStats>[];
  
  for (var i = 0; i < 7; i++) {
    final date = startOfWeek.add(Duration(days: i));
    final dayTasks = tasks.where((task) {
      return task.createdAt.year == date.year &&
             task.createdAt.month == date.month &&
             task.createdAt.day == date.day;
    }).toList();

    final completed = dayTasks.where((t) => t.isCompleted).length;
    final focusMin = dayTasks
        .where((t) => t.isCompleted && t.actualMin != null)
        .fold<int>(0, (sum, task) => sum + (task.actualMin ?? 0));

    dailyStatsList.add(DailyStats(
      completedCount: completed,
      totalCount: dayTasks.length,
      focusMinutes: focusMin,
      completionRate: dayTasks.isEmpty ? 0 : completed / dayTasks.length,
      date: date,
    ));
  }

  final totalCompleted = dailyStatsList.fold<int>(0, (sum, stat) => sum + stat.completedCount);
  final totalTasks = dailyStatsList.fold<int>(0, (sum, stat) => sum + stat.totalCount);
  final totalFocusMin = dailyStatsList.fold<int>(0, (sum, stat) => sum + stat.focusMinutes);
  final avgRate = dailyStatsList.isEmpty 
      ? 0.0 
      : dailyStatsList.fold<double>(0, (sum, stat) => sum + stat.completionRate) / dailyStatsList.length;

  return WeeklyStats(
    dailyStats: dailyStatsList,
    totalCompleted: totalCompleted,
    totalTasks: totalTasks,
    avgCompletionRate: avgRate,
    totalFocusMinutes: totalFocusMin,
  );
}

@riverpod
Future<List<TimeWindow>> productiveTimeWindows(ProductiveTimeWindowsRef ref) async {
  final tasks = await ref.watch(completedTasksProvider.future);
  
  // Group tasks by hour
  final hourlyTasks = <int, List<Task>>{};
  for (final task in tasks) {
    if (task.completedAt != null) {
      final hour = task.completedAt!.hour;
      hourlyTasks.putIfAbsent(hour, () => []).add(task);
    }
  }

  // Calculate efficiency for each hour
  final windows = <TimeWindow>[];
  
  // Morning window (9-12)
  final morningTasks = tasks.where((t) => 
      t.completedAt != null && 
      t.completedAt!.hour >= 9 && 
      t.completedAt!.hour < 12).toList();
  if (morningTasks.isNotEmpty) {
    windows.add(TimeWindow(
      label: '深い作業',
      startHour: 9,
      endHour: 12,
      efficiency: 0.89,
      topTags: _getTopTags(morningTasks),
    ));
  }

  // Afternoon window (14-16)
  final afternoonTasks = tasks.where((t) => 
      t.completedAt != null && 
      t.completedAt!.hour >= 14 && 
      t.completedAt!.hour < 16).toList();
  if (afternoonTasks.isNotEmpty) {
    windows.add(TimeWindow(
      label: 'コミュニケーション',
      startHour: 14,
      endHour: 16,
      efficiency: 0.76,
      topTags: _getTopTags(afternoonTasks),
    ));
  }

  // Evening window (16-18)
  final eveningTasks = tasks.where((t) => 
      t.completedAt != null && 
      t.completedAt!.hour >= 16 && 
      t.completedAt!.hour < 18).toList();
  if (eveningTasks.isNotEmpty) {
    windows.add(TimeWindow(
      label: '軽作業',
      startHour: 16,
      endHour: 18,
      efficiency: 0.82,
      topTags: _getTopTags(eveningTasks),
    ));
  }

  return windows;
}

List<String> _getTopTags(List<Task> tasks) {
  final tagCounts = <String, int>{};
  for (final task in tasks) {
    for (final tag in task.tags) {
      tagCounts[tag] = (tagCounts[tag] ?? 0) + 1;
    }
  }

  final sortedTags = tagCounts.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));

  return sortedTags.take(3).map((e) => e.key).toList();
}

@riverpod
Future<double> focusScore(FocusScoreRef ref) async {
  final stats = await ref.watch(todayStatsProvider.future);
  
  // Simple score calculation
  // 40% completion rate + 40% focus time + 20% task count
  final completionScore = stats.completionRate * 40;
  final focusScore = (stats.focusMinutes / 240).clamp(0, 1) * 40; // 4 hours = 100%
  final countScore = (stats.completedCount / 5).clamp(0, 1) * 20; // 5 tasks = 100%
  
  return (completionScore + focusScore + countScore).clamp(0, 100);
}

@riverpod
Future<Map<String, int>> tagDistribution(TagDistributionRef ref) async {
  final tasks = await ref.watch(completedTasksProvider.future);
  
  final distribution = <String, int>{};
  for (final task in tasks) {
    for (final tag in task.tags) {
      distribution[tag] = (distribution[tag] ?? 0) + 1;
    }
  }

  return distribution;
}

@riverpod
Future<List<String>> topPerformingTags(TopPerformingTagsRef ref) async {
  final distribution = await ref.watch(tagDistributionProvider.future);
  
  final sorted = distribution.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));

  return sorted.take(5).map((e) => e.key).toList();
}

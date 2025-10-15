import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:fieldnote/domain/entities/event.dart';
import 'package:fieldnote/domain/entities/task.dart';
import 'package:fieldnote/features/tasks/presentation/providers/task_providers.dart';

part 'schedule_providers.g.dart';

@riverpod
class SelectedDate extends _$SelectedDate {
  @override
  DateTime build() {
    return DateTime.now();
  }

  void setDate(DateTime date) {
    state = date;
  }

  void nextDay() {
    state = state.add(const Duration(days: 1));
  }

  void previousDay() {
    state = state.subtract(const Duration(days: 1));
  }

  void today() {
    state = DateTime.now();
  }
}

@riverpod
class WeekDates extends _$WeekDates {
  @override
  List<DateTime> build() {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    return List.generate(7, (index) => startOfWeek.add(Duration(days: index)));
  }

  void nextWeek() {
    state = state.map((date) => date.add(const Duration(days: 7))).toList();
  }

  void previousWeek() {
    state = state.map((date) => date.subtract(const Duration(days: 7))).toList();
  }

  void thisWeek() {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    state = List.generate(7, (index) => startOfWeek.add(Duration(days: index)));
  }
}

@riverpod
Future<List<Event>> eventsForDate(EventsForDateRef ref, DateTime date) async {
  final tasks = await ref.watch(tasksProvider.future);
  
  // Convert scheduled tasks to events
  final events = tasks
      .where((task) => 
          task.startAt != null &&
          task.startAt!.year == date.year &&
          task.startAt!.month == date.month &&
          task.startAt!.day == date.day)
      .map((task) => Event(
            id: task.id,
            ownerUid: task.ownerUid,
            taskId: task.id,
            title: task.title,
            description: task.notes,
            startAt: task.startAt!,
            endAt: task.startAt!.add(Duration(minutes: task.estimateMin ?? 60)),
            source: EventSource.fieldnote,
            createdAt: task.createdAt,
            updatedAt: task.updatedAt,
          ))
      .toList();

  // Sort by start time
  events.sort((a, b) => a.startAt.compareTo(b.startAt));
  
  return events;
}

@riverpod
Future<List<Event>> eventsForWeek(EventsForWeekRef ref) async {
  final weekDates = ref.watch(weekDatesProvider);
  final tasks = await ref.watch(tasksProvider.future);
  
  final startOfWeek = weekDates.first;
  final endOfWeek = weekDates.last.add(const Duration(days: 1));
  
  final events = tasks
      .where((task) => 
          task.startAt != null &&
          task.startAt!.isAfter(startOfWeek) &&
          task.startAt!.isBefore(endOfWeek))
      .map((task) => Event(
            id: task.id,
            ownerUid: task.ownerUid,
            taskId: task.id,
            title: task.title,
            description: task.notes,
            startAt: task.startAt!,
            endAt: task.startAt!.add(Duration(minutes: task.estimateMin ?? 60)),
            source: EventSource.fieldnote,
            createdAt: task.createdAt,
            updatedAt: task.updatedAt,
          ))
      .toList();

  events.sort((a, b) => a.startAt.compareTo(b.startAt));
  
  return events;
}

@riverpod
Future<Map<int, int>> taskCountByHour(TaskCountByHourRef ref, DateTime date) async {
  final events = await ref.watch(eventsForDateProvider(date).future);
  
  final countMap = <int, int>{};
  for (var hour = 0; hour < 24; hour++) {
    countMap[hour] = 0;
  }
  
  for (final event in events) {
    final hour = event.startAt.hour;
    countMap[hour] = (countMap[hour] ?? 0) + 1;
  }
  
  return countMap;
}

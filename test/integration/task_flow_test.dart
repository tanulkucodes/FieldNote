import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fieldnote/domain/entities/task.dart';
import 'package:fieldnote/features/tasks/presentation/providers/task_providers.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:fieldnote/domain/repositories/task_repository.dart';
import 'package:fieldnote/core/utils/result.dart';

@GenerateMocks([TaskRepository])
import 'task_flow_test.mocks.dart';

void main() {
  late MockTaskRepository mockRepository;
  late ProviderContainer container;

  setUp(() {
    mockRepository = MockTaskRepository();
    container = ProviderContainer(
      overrides: [
        taskRepositoryProvider.overrideWithValue(mockRepository),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  group('Task Flow Integration Tests', () {
    test('Complete task flow: create -> update -> complete -> delete', () async {
      final testTask = Task(
        id: '1',
        ownerUid: 'user1',
        title: 'Test Task',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      // Setup mocks
      when(mockRepository.getTasks())
          .thenAnswer((_) async => const Result.success([]));
      when(mockRepository.createTask(any))
          .thenAnswer((_) async => const Result.success(null));
      when(mockRepository.updateTask(any))
          .thenAnswer((_) async => const Result.success(null));
      when(mockRepository.deleteTask(any))
          .thenAnswer((_) async => const Result.success(null));

      // Create task
      await container.read(tasksProvider.notifier).addTask(
        title: testTask.title,
      );

      verify(mockRepository.createTask(any)).called(1);

      // Update task
      final updatedTask = testTask.copyWith(
        title: 'Updated Task',
        priority: TaskPriority.high,
      );
      await container.read(tasksProvider.notifier).updateTask(updatedTask);

      verify(mockRepository.updateTask(any)).called(1);

      // Complete task
      when(mockRepository.getTask('1'))
          .thenAnswer((_) async => Result.success(testTask));
      
      await container.read(tasksProvider.notifier).completeTask('1');

      verify(mockRepository.getTask('1')).called(1);
      verify(mockRepository.updateTask(any)).called(1);

      // Delete task
      await container.read(tasksProvider.notifier).deleteTask('1');

      verify(mockRepository.deleteTask('1')).called(1);
    });

    test('Filter tasks by status', () async {
      final tasks = [
        Task(
          id: '1',
          ownerUid: 'user1',
          title: 'Inbox Task',
          status: TaskStatus.inbox,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
        Task(
          id: '2',
          ownerUid: 'user1',
          title: 'Scheduled Task',
          status: TaskStatus.scheduled,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
        Task(
          id: '3',
          ownerUid: 'user1',
          title: 'Completed Task',
          status: TaskStatus.completed,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      ];

      when(mockRepository.getTasks())
          .thenAnswer((_) async => Result.success(tasks));

      final allTasks = await container.read(tasksProvider.future);
      expect(allTasks.length, 3);

      final inboxTasks = await container.read(inboxTasksProvider.future);
      expect(inboxTasks.length, 1);
      expect(inboxTasks.first.status, TaskStatus.inbox);

      final scheduledTasks = await container.read(scheduledTasksProvider.future);
      expect(scheduledTasks.length, 1);
      expect(scheduledTasks.first.status, TaskStatus.scheduled);

      final completedTasks = await container.read(completedTasksProvider.future);
      expect(completedTasks.length, 1);
      expect(completedTasks.first.status, TaskStatus.completed);
    });

    test('Handle repository errors gracefully', () async {
      when(mockRepository.getTasks())
          .thenAnswer((_) async => const Result.failure(Failure.serverError()));

      final result = await container.read(tasksProvider.future);
      
      // Should return empty list on error
      expect(result, isEmpty);
    });
  });
}

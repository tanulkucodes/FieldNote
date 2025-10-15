import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:fieldnote/core/utils/result.dart';
import 'package:fieldnote/domain/entities/task.dart';
import 'package:fieldnote/domain/repositories/task_repository.dart';
import 'package:fieldnote/domain/usecases/get_tasks.dart';

@GenerateMocks([TaskRepository])
import 'get_tasks_test.mocks.dart';

void main() {
  late GetTasks useCase;
  late MockTaskRepository mockRepository;

  setUp(() {
    mockRepository = MockTaskRepository();
    useCase = GetTasks(mockRepository);
  });

  final testTasks = [
    Task(
      id: '1',
      ownerUid: 'user1',
      title: 'Task 1',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    Task(
      id: '2',
      ownerUid: 'user1',
      title: 'Task 2',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
  ];

  test('should get all tasks successfully', () async {
    // Arrange
    when(mockRepository.getTasks())
        .thenAnswer((_) async => Result.success(testTasks));

    // Act
    final result = await useCase();

    // Assert
    expect(result.isSuccess, true);
    result.when(
      success: (tasks) => expect(tasks.length, 2),
      failure: (_) => fail('Should not fail'),
    );
    verify(mockRepository.getTasks());
  });

  test('should filter tasks by status', () async {
    // Arrange
    when(mockRepository.getTasks(status: TaskStatus.inbox))
        .thenAnswer((_) async => Result.success(testTasks));

    // Act
    final result = await useCase(status: TaskStatus.inbox);

    // Assert
    expect(result.isSuccess, true);
    verify(mockRepository.getTasks(status: TaskStatus.inbox));
  });

  test('should return failure when repository fails', () async {
    // Arrange
    when(mockRepository.getTasks())
        .thenAnswer((_) async => const Result.failure(Failure.serverError()));

    // Act
    final result = await useCase();

    // Assert
    expect(result.isFailure, true);
  });
}

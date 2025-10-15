import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:fieldnote/core/utils/result.dart';
import 'package:fieldnote/domain/entities/task.dart';
import 'package:fieldnote/domain/repositories/task_repository.dart';
import 'package:fieldnote/domain/usecases/create_task.dart';

@GenerateMocks([TaskRepository])
import 'create_task_test.mocks.dart';

void main() {
  late CreateTask useCase;
  late MockTaskRepository mockRepository;

  setUp(() {
    mockRepository = MockTaskRepository();
    useCase = CreateTask(mockRepository);
  });

  final testTask = Task(
    id: '1',
    ownerUid: 'user1',
    title: 'Test Task',
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );

  test('should create task successfully', () async {
    // Arrange
    when(mockRepository.createTask(testTask))
        .thenAnswer((_) async => const Result.success(null));

    // Act
    final result = await useCase(testTask);

    // Assert
    expect(result.isSuccess, true);
    verify(mockRepository.createTask(testTask));
    verifyNoMoreInteractions(mockRepository);
  });

  test('should return failure when repository fails', () async {
    // Arrange
    when(mockRepository.createTask(testTask))
        .thenAnswer((_) async => const Result.failure(Failure.serverError()));

    // Act
    final result = await useCase(testTask);

    // Assert
    expect(result.isFailure, true);
    verify(mockRepository.createTask(testTask));
  });
}

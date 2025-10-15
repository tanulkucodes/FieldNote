import 'package:fieldnote/core/utils/result.dart';
import 'package:fieldnote/domain/entities/task.dart';
import 'package:fieldnote/domain/repositories/task_repository.dart';

class CompleteTask {
  final TaskRepository repository;

  CompleteTask(this.repository);

  Future<Result<void>> call(String taskId) async {
    final result = await repository.getTask(taskId);
    
    return result.when(
      success: (task) async {
        final completedTask = task.copyWith(
          status: TaskStatus.completed,
          completedAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        return await repository.updateTask(completedTask);
      },
      failure: (failure) => Result.failure(failure),
    );
  }
}

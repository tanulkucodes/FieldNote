import 'package:fieldnote/core/utils/result.dart';
import 'package:fieldnote/domain/repositories/task_repository.dart';

class DeleteTask {
  final TaskRepository repository;

  DeleteTask(this.repository);

  Future<Result<void>> call(String taskId) async {
    return await repository.deleteTask(taskId);
  }
}

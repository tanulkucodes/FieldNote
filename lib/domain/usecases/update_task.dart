import 'package:fieldnote/core/utils/result.dart';
import 'package:fieldnote/domain/entities/task.dart';
import 'package:fieldnote/domain/repositories/task_repository.dart';

class UpdateTask {
  final TaskRepository repository;

  UpdateTask(this.repository);

  Future<Result<void>> call(Task task) async {
    return await repository.updateTask(task);
  }
}

import 'package:fieldnote/core/utils/result.dart';
import 'package:fieldnote/domain/entities/task.dart';
import 'package:fieldnote/domain/repositories/task_repository.dart';

class GetTasks {
  final TaskRepository repository;

  GetTasks(this.repository);

  Future<Result<List<Task>>> call({
    TaskStatus? status,
    List<String>? tags,
    String? projectId,
  }) async {
    return await repository.getTasks(
      status: status,
      tags: tags,
      projectId: projectId,
    );
  }
}

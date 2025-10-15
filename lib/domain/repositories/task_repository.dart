import 'package:fieldnote/core/utils/result.dart';
import 'package:fieldnote/domain/entities/task.dart';

abstract class TaskRepository {
  Future<Result<List<Task>>> getTasks({
    TaskStatus? status,
    List<String>? tags,
    String? projectId,
  });
  
  Future<Result<Task>> getTask(String id);
  
  Future<Result<void>> createTask(Task task);
  
  Future<Result<void>> updateTask(Task task);
  
  Future<Result<void>> deleteTask(String id);
  
  Future<Result<List<Task>>> getTasksByDateRange(
    DateTime start,
    DateTime end,
  );
  
  Stream<List<Task>> watchTasks();
}

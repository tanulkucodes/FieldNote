import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fieldnote/core/error/exceptions.dart';
import 'package:fieldnote/data/dto/task_dto.dart';
import 'package:fieldnote/domain/entities/task.dart';

class FirestoreTaskDataSource {
  final FirebaseFirestore firestore;

  FirestoreTaskDataSource(this.firestore);

  Future<List<TaskDto>> getTasks(String userId, {
    TaskStatus? status,
    List<String>? tags,
    String? projectId,
  }) async {
    try {
      Query query = firestore
          .collection('tasks')
          .where('ownerUid', isEqualTo: userId);

      if (status != null) {
        query = query.where('status', isEqualTo: status.name);
      }

      if (projectId != null) {
        query = query.where('projectId', isEqualTo: projectId);
      }

      if (tags != null && tags.isNotEmpty) {
        query = query.where('tags', arrayContainsAny: tags);
      }

      final snapshot = await query.get();
      return snapshot.docs.map((doc) => TaskDto.fromFirestore(doc)).toList();
    } catch (e) {
      throw ServerException('Failed to fetch tasks: $e');
    }
  }

  Future<TaskDto> getTask(String taskId) async {
    try {
      final doc = await firestore.collection('tasks').doc(taskId).get();
      
      if (!doc.exists) {
        throw NotFoundException('Task not found');
      }

      return TaskDto.fromFirestore(doc);
    } catch (e) {
      if (e is NotFoundException) rethrow;
      throw ServerException('Failed to fetch task: $e');
    }
  }

  Future<void> createTask(TaskDto task) async {
    try {
      await firestore.collection('tasks').doc(task.id).set(task.toFirestore());
    } catch (e) {
      throw ServerException('Failed to create task: $e');
    }
  }

  Future<void> updateTask(TaskDto task) async {
    try {
      await firestore.collection('tasks').doc(task.id).update(task.toFirestore());
    } catch (e) {
      throw ServerException('Failed to update task: $e');
    }
  }

  Future<void> deleteTask(String taskId) async {
    try {
      await firestore.collection('tasks').doc(taskId).delete();
    } catch (e) {
      throw ServerException('Failed to delete task: $e');
    }
  }

  Stream<List<TaskDto>> watchTasks(String userId) {
    return firestore
        .collection('tasks')
        .where('ownerUid', isEqualTo: userId)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => TaskDto.fromFirestore(doc)).toList());
  }

  Future<List<TaskDto>> getTasksByDateRange(
    String userId,
    DateTime start,
    DateTime end,
  ) async {
    try {
      final snapshot = await firestore
          .collection('tasks')
          .where('ownerUid', isEqualTo: userId)
          .where('startAt', isGreaterThanOrEqualTo: Timestamp.fromDate(start))
          .where('startAt', isLessThanOrEqualTo: Timestamp.fromDate(end))
          .get();

      return snapshot.docs.map((doc) => TaskDto.fromFirestore(doc)).toList();
    } catch (e) {
      throw ServerException('Failed to fetch tasks by date range: $e');
    }
  }
}

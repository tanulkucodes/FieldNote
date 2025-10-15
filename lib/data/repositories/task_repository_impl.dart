import 'package:fieldnote/core/error/exceptions.dart';
import 'package:fieldnote/core/error/failures.dart';
import 'package:fieldnote/core/utils/result.dart';
import 'package:fieldnote/data/datasources/local/database.dart';
import 'package:fieldnote/data/datasources/remote/firestore_task_datasource.dart';
import 'package:fieldnote/data/dto/task_dto.dart';
import 'package:fieldnote/domain/entities/task.dart';
import 'package:fieldnote/domain/repositories/task_repository.dart';
import 'package:drift/drift.dart' as drift;
import 'dart:convert';

class TaskRepositoryImpl implements TaskRepository {
  final FirestoreTaskDataSource remoteDataSource;
  final AppDatabase localDataSource;
  final String userId;

  TaskRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.userId,
  });

  @override
  Future<Result<List<Task>>> getTasks({
    TaskStatus? status,
    List<String>? tags,
    String? projectId,
  }) async {
    try {
      // Try remote first
      final remoteTasks = await remoteDataSource.getTasks(
        userId,
        status: status,
        tags: tags,
        projectId: projectId,
      );

      // Update local cache
      for (final dto in remoteTasks) {
        await _saveToLocal(dto);
      }

      return Result.success(remoteTasks.map((dto) => dto.toEntity()).toList());
    } on NetworkException catch (e) {
      // Fallback to local
      final localTasks = await localDataSource.getAllTasks();
      return Result.success(localTasks.map((t) => _taskFromDrift(t)).toList());
    } on ServerException catch (e) {
      return Result.failure(Failure.serverError(e.message));
    } catch (e) {
      return Result.failure(Failure.unknownError(e.toString()));
    }
  }

  @override
  Future<Result<Task>> getTask(String id) async {
    try {
      final dto = await remoteDataSource.getTask(id);
      await _saveToLocal(dto);
      return Result.success(dto.toEntity());
    } on NotFoundException catch (e) {
      return Result.failure(Failure.notFoundError(e.message));
    } on NetworkException catch (e) {
      // Fallback to local
      final localTask = await localDataSource.getTaskById(id);
      if (localTask != null) {
        return Result.success(_taskFromDrift(localTask));
      }
      return Result.failure(Failure.networkError(e.message));
    } catch (e) {
      return Result.failure(Failure.unknownError(e.toString()));
    }
  }

  @override
  Future<Result<void>> createTask(Task task) async {
    try {
      final dto = TaskDto.fromEntity(task);
      
      // Save to local first
      await _saveToLocal(dto, isSynced: false);
      
      // Add to sync queue
      await localDataSource.addToSyncQueue(
        SyncQueueCompanion(
          entityType: const drift.Value('task'),
          entityId: drift.Value(task.id),
          operation: const drift.Value('create'),
          data: drift.Value(jsonEncode(dto.toFirestore())),
          createdAt: drift.Value(DateTime.now()),
        ),
      );

      // Try to sync immediately
      try {
        await remoteDataSource.createTask(dto);
        await _markAsSynced(task.id);
      } catch (e) {
        // Will be synced later
      }

      return const Result.success(null);
    } catch (e) {
      return Result.failure(Failure.unknownError(e.toString()));
    }
  }

  @override
  Future<Result<void>> updateTask(Task task) async {
    try {
      final dto = TaskDto.fromEntity(task);
      
      await _saveToLocal(dto, isSynced: false);
      
      await localDataSource.addToSyncQueue(
        SyncQueueCompanion(
          entityType: const drift.Value('task'),
          entityId: drift.Value(task.id),
          operation: const drift.Value('update'),
          data: drift.Value(jsonEncode(dto.toFirestore())),
          createdAt: drift.Value(DateTime.now()),
        ),
      );

      try {
        await remoteDataSource.updateTask(dto);
        await _markAsSynced(task.id);
      } catch (e) {
        // Will be synced later
      }

      return const Result.success(null);
    } catch (e) {
      return Result.failure(Failure.unknownError(e.toString()));
    }
  }

  @override
  Future<Result<void>> deleteTask(String id) async {
    try {
      await localDataSource.deleteTask(id);
      
      await localDataSource.addToSyncQueue(
        SyncQueueCompanion(
          entityType: const drift.Value('task'),
          entityId: drift.Value(id),
          operation: const drift.Value('delete'),
          data: const drift.Value('{}'),
          createdAt: drift.Value(DateTime.now()),
        ),
      );

      try {
        await remoteDataSource.deleteTask(id);
      } catch (e) {
        // Will be synced later
      }

      return const Result.success(null);
    } catch (e) {
      return Result.failure(Failure.unknownError(e.toString()));
    }
  }

  @override
  Future<Result<List<Task>>> getTasksByDateRange(
    DateTime start,
    DateTime end,
  ) async {
    try {
      final dtos = await remoteDataSource.getTasksByDateRange(userId, start, end);
      return Result.success(dtos.map((dto) => dto.toEntity()).toList());
    } catch (e) {
      return Result.failure(Failure.serverError(e.toString()));
    }
  }

  @override
  Stream<List<Task>> watchTasks() {
    return localDataSource.watchTasks().map(
      (tasks) => tasks.map((t) => _taskFromDrift(t)).toList(),
    );
  }

  // Helper methods
  Future<void> _saveToLocal(TaskDto dto, {bool isSynced = true}) async {
    final companion = TasksCompanion(
      id: drift.Value(dto.id),
      ownerUid: drift.Value(dto.ownerUid),
      title: drift.Value(dto.title),
      notes: drift.Value(dto.notes),
      projectId: drift.Value(dto.projectId),
      tags: drift.Value(jsonEncode(dto.tags)),
      priority: drift.Value(dto.priority),
      estimateMin: drift.Value(dto.estimateMin),
      actualMin: drift.Value(dto.actualMin),
      dueAt: drift.Value(dto.dueAt?.toDate()),
      startAt: drift.Value(dto.startAt?.toDate()),
      status: drift.Value(dto.status),
      completedAt: drift.Value(dto.completedAt?.toDate()),
      createdAt: drift.Value(dto.createdAt.toDate()),
      updatedAt: drift.Value(dto.updatedAt.toDate()),
      version: drift.Value(dto.version),
      isSynced: drift.Value(isSynced),
    );

    await localDataSource.insertTask(companion);
  }

  Future<void> _markAsSynced(String taskId) async {
    final task = await localDataSource.getTaskById(taskId);
    if (task != null) {
      await localDataSource.updateTask(
        task.copyWith(isSynced: true).toCompanion(true),
      );
    }
  }

  Task _taskFromDrift(drift.Task driftTask) {
    return Task(
      id: driftTask.id,
      ownerUid: driftTask.ownerUid,
      title: driftTask.title,
      notes: driftTask.notes,
      projectId: driftTask.projectId,
      tags: List<String>.from(jsonDecode(driftTask.tags)),
      priority: _parsePriority(driftTask.priority),
      estimateMin: driftTask.estimateMin,
      actualMin: driftTask.actualMin,
      dueAt: driftTask.dueAt,
      startAt: driftTask.startAt,
      status: _parseStatus(driftTask.status),
      completedAt: driftTask.completedAt,
      createdAt: driftTask.createdAt,
      updatedAt: driftTask.updatedAt,
      version: driftTask.version,
    );
  }

  TaskPriority _parsePriority(String priority) {
    switch (priority) {
      case 'high':
        return TaskPriority.high;
      case 'low':
        return TaskPriority.low;
      default:
        return TaskPriority.medium;
    }
  }

  TaskStatus _parseStatus(String status) {
    switch (status) {
      case 'scheduled':
        return TaskStatus.scheduled;
      case 'completed':
        return TaskStatus.completed;
      case 'archived':
        return TaskStatus.archived;
      default:
        return TaskStatus.inbox;
    }
  }
}

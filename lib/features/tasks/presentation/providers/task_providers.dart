import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:fieldnote/data/datasources/local/database.dart';
import 'package:fieldnote/data/datasources/remote/firestore_task_datasource.dart';
import 'package:fieldnote/data/repositories/task_repository_impl.dart';
import 'package:fieldnote/domain/entities/task.dart';
import 'package:fieldnote/domain/repositories/task_repository.dart';
import 'package:fieldnote/domain/usecases/create_task.dart';
import 'package:fieldnote/domain/usecases/get_tasks.dart';
import 'package:fieldnote/domain/usecases/update_task.dart';
import 'package:fieldnote/domain/usecases/delete_task.dart';
import 'package:fieldnote/domain/usecases/complete_task.dart';
import 'package:uuid/uuid.dart';

part 'task_providers.g.dart';

// Database provider
@riverpod
AppDatabase appDatabase(AppDatabaseRef ref) {
  return AppDatabase();
}

// Firestore provider
@riverpod
FirebaseFirestore firestore(FirestoreRef ref) {
  return FirebaseFirestore.instance;
}

// Task data source provider
@riverpod
FirestoreTaskDataSource firestoreTaskDataSource(
  FirestoreTaskDataSourceRef ref,
) {
  return FirestoreTaskDataSource(ref.watch(firestoreProvider));
}

// Task repository provider
@riverpod
TaskRepository taskRepository(TaskRepositoryRef ref) {
  final user = FirebaseAuth.instance.currentUser;
  return TaskRepositoryImpl(
    remoteDataSource: ref.watch(firestoreTaskDataSourceProvider),
    localDataSource: ref.watch(appDatabaseProvider),
    userId: user?.uid ?? 'local',
  );
}

// Use cases
@riverpod
CreateTask createTaskUseCase(CreateTaskUseCaseRef ref) {
  return CreateTask(ref.watch(taskRepositoryProvider));
}

@riverpod
GetTasks getTasksUseCase(GetTasksUseCaseRef ref) {
  return GetTasks(ref.watch(taskRepositoryProvider));
}

@riverpod
UpdateTask updateTaskUseCase(UpdateTaskUseCaseRef ref) {
  return UpdateTask(ref.watch(taskRepositoryProvider));
}

@riverpod
DeleteTask deleteTaskUseCase(DeleteTaskUseCaseRef ref) {
  return DeleteTask(ref.watch(taskRepositoryProvider));
}

@riverpod
CompleteTask completeTaskUseCase(CompleteTaskUseCaseRef ref) {
  return CompleteTask(ref.watch(taskRepositoryProvider));
}

// Tasks notifier
@riverpod
class Tasks extends _$Tasks {
  @override
  Future<List<Task>> build() async {
    final result = await ref.read(getTasksUseCaseProvider).call();
    return result.when(
      success: (tasks) => tasks,
      failure: (_) => [],
    );
  }

  Future<void> addTask({
    required String title,
    String? notes,
    String? projectId,
    List<String>? tags,
    TaskPriority? priority,
    int? estimateMin,
    DateTime? dueAt,
    DateTime? startAt,
  }) async {
    state = const AsyncValue.loading();
    
    final task = Task(
      id: const Uuid().v4(),
      ownerUid: FirebaseAuth.instance.currentUser?.uid ?? 'local',
      title: title,
      notes: notes,
      projectId: projectId,
      tags: tags ?? [],
      priority: priority ?? TaskPriority.medium,
      estimateMin: estimateMin,
      dueAt: dueAt,
      startAt: startAt,
      status: TaskStatus.inbox,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    final result = await ref.read(createTaskUseCaseProvider).call(task);
    
    result.when(
      success: (_) async {
        // Refresh list
        final tasksResult = await ref.read(getTasksUseCaseProvider).call();
        state = tasksResult.when(
          success: (tasks) => AsyncValue.data(tasks),
          failure: (failure) => AsyncValue.error(failure, StackTrace.current),
        );
      },
      failure: (failure) {
        state = AsyncValue.error(failure, StackTrace.current);
      },
    );
  }

  Future<void> updateTask(Task task) async {
    state = const AsyncValue.loading();
    
    final updatedTask = task.copyWith(updatedAt: DateTime.now());
    final result = await ref.read(updateTaskUseCaseProvider).call(updatedTask);
    
    result.when(
      success: (_) async {
        final tasksResult = await ref.read(getTasksUseCaseProvider).call();
        state = tasksResult.when(
          success: (tasks) => AsyncValue.data(tasks),
          failure: (failure) => AsyncValue.error(failure, StackTrace.current),
        );
      },
      failure: (failure) {
        state = AsyncValue.error(failure, StackTrace.current);
      },
    );
  }

  Future<void> completeTask(String taskId) async {
    final result = await ref.read(completeTaskUseCaseProvider).call(taskId);
    
    result.when(
      success: (_) async {
        final tasksResult = await ref.read(getTasksUseCaseProvider).call();
        state = tasksResult.when(
          success: (tasks) => AsyncValue.data(tasks),
          failure: (failure) => AsyncValue.error(failure, StackTrace.current),
        );
      },
      failure: (failure) {
        state = AsyncValue.error(failure, StackTrace.current);
      },
    );
  }

  Future<void> deleteTask(String taskId) async {
    final result = await ref.read(deleteTaskUseCaseProvider).call(taskId);
    
    result.when(
      success: (_) async {
        final tasksResult = await ref.read(getTasksUseCaseProvider).call();
        state = tasksResult.when(
          success: (tasks) => AsyncValue.data(tasks),
          failure: (failure) => AsyncValue.error(failure, StackTrace.current),
        );
      },
      failure: (failure) {
        state = AsyncValue.error(failure, StackTrace.current);
      },
    );
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    final result = await ref.read(getTasksUseCaseProvider).call();
    state = result.when(
      success: (tasks) => AsyncValue.data(tasks),
      failure: (failure) => AsyncValue.error(failure, StackTrace.current),
    );
  }
}

// Filtered tasks providers
@riverpod
Future<List<Task>> inboxTasks(InboxTasksRef ref) async {
  final tasks = await ref.watch(tasksProvider.future);
  return tasks.where((t) => t.status == TaskStatus.inbox).toList();
}

@riverpod
Future<List<Task>> scheduledTasks(ScheduledTasksRef ref) async {
  final tasks = await ref.watch(tasksProvider.future);
  return tasks.where((t) => t.status == TaskStatus.scheduled).toList();
}

@riverpod
Future<List<Task>> completedTasks(CompletedTasksRef ref) async {
  final tasks = await ref.watch(tasksProvider.future);
  return tasks.where((t) => t.status == TaskStatus.completed).toList();
}

@riverpod
Future<List<Task>> todayTasks(TodayTasksRef ref) async {
  final tasks = await ref.watch(tasksProvider.future);
  return tasks.where((t) => t.isDueToday).toList();
}

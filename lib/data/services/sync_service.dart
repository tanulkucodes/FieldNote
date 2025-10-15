import 'dart:async';
import 'dart:convert';
import 'package:fieldnote/core/utils/logger.dart';
import 'package:fieldnote/data/datasources/local/database.dart';
import 'package:fieldnote/data/datasources/remote/firestore_task_datasource.dart';
import 'package:fieldnote/data/dto/task_dto.dart';

class SyncService {
  final AppDatabase localDb;
  final FirestoreTaskDataSource remoteDataSource;
  Timer? _syncTimer;
  bool _isSyncing = false;

  SyncService({
    required this.localDb,
    required this.remoteDataSource,
  });

  void startPeriodicSync({Duration interval = const Duration(minutes: 15)}) {
    _syncTimer?.cancel();
    _syncTimer = Timer.periodic(interval, (_) => syncAll());
  }

  void stopPeriodicSync() {
    _syncTimer?.cancel();
    _syncTimer = null;
  }

  Future<void> syncAll() async {
    if (_isSyncing) {
      AppLogger.info('Sync already in progress, skipping');
      return;
    }

    _isSyncing = true;
    AppLogger.info('Starting sync...');

    try {
      final pendingItems = await localDb.getPendingSyncItems();
      AppLogger.info('Found ${pendingItems.length} items to sync');

      for (final item in pendingItems) {
        try {
          await _syncItem(item);
          await localDb.removeSyncItem(item.id);
          AppLogger.info('Synced ${item.entityType} ${item.entityId}');
        } catch (e) {
          AppLogger.error('Failed to sync ${item.entityType} ${item.entityId}', e);
          
          // Increment retry count
          if (item.retryCount >= 5) {
            AppLogger.warning('Max retries reached, removing from queue');
            await localDb.removeSyncItem(item.id);
          }
        }
      }

      AppLogger.info('Sync completed');
    } catch (e) {
      AppLogger.error('Sync failed', e);
    } finally {
      _isSyncing = false;
    }
  }

  Future<void> _syncItem(SyncQueueData item) async {
    switch (item.entityType) {
      case 'task':
        await _syncTask(item);
        break;
      default:
        AppLogger.warning('Unknown entity type: ${item.entityType}');
    }
  }

  Future<void> _syncTask(SyncQueueData item) async {
    final data = jsonDecode(item.data) as Map<String, dynamic>;

    switch (item.operation) {
      case 'create':
        final dto = TaskDto(
          id: item.entityId,
          ownerUid: data['ownerUid'],
          title: data['title'],
          notes: data['notes'],
          projectId: data['projectId'],
          tags: List<String>.from(data['tags'] ?? []),
          priority: data['priority'],
          estimateMin: data['estimateMin'],
          actualMin: data['actualMin'],
          dueAt: data['dueAt'],
          startAt: data['startAt'],
          status: data['status'],
          completedAt: data['completedAt'],
          createdAt: data['createdAt'],
          updatedAt: data['updatedAt'],
          version: data['version'],
        );
        await remoteDataSource.createTask(dto);
        break;

      case 'update':
        final dto = TaskDto(
          id: item.entityId,
          ownerUid: data['ownerUid'],
          title: data['title'],
          notes: data['notes'],
          projectId: data['projectId'],
          tags: List<String>.from(data['tags'] ?? []),
          priority: data['priority'],
          estimateMin: data['estimateMin'],
          actualMin: data['actualMin'],
          dueAt: data['dueAt'],
          startAt: data['startAt'],
          status: data['status'],
          completedAt: data['completedAt'],
          createdAt: data['createdAt'],
          updatedAt: data['updatedAt'],
          version: data['version'],
        );
        await remoteDataSource.updateTask(dto);
        break;

      case 'delete':
        await remoteDataSource.deleteTask(item.entityId);
        break;

      default:
        AppLogger.warning('Unknown operation: ${item.operation}');
    }
  }

  void dispose() {
    stopPeriodicSync();
  }
}

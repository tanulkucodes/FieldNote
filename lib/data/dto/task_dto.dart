import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fieldnote/domain/entities/task.dart';

class TaskDto {
  final String id;
  final String ownerUid;
  final String title;
  final String? notes;
  final String? projectId;
  final List<String> tags;
  final String priority;
  final int? estimateMin;
  final int? actualMin;
  final Timestamp? dueAt;
  final Timestamp? startAt;
  final String status;
  final Timestamp? completedAt;
  final Timestamp createdAt;
  final Timestamp updatedAt;
  final int version;

  TaskDto({
    required this.id,
    required this.ownerUid,
    required this.title,
    this.notes,
    this.projectId,
    required this.tags,
    required this.priority,
    this.estimateMin,
    this.actualMin,
    this.dueAt,
    this.startAt,
    required this.status,
    this.completedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
  });

  factory TaskDto.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return TaskDto(
      id: doc.id,
      ownerUid: data['ownerUid'] ?? '',
      title: data['title'] ?? '',
      notes: data['notes'],
      projectId: data['projectId'],
      tags: List<String>.from(data['tags'] ?? []),
      priority: data['priority'] ?? 'medium',
      estimateMin: data['estimateMin'],
      actualMin: data['actualMin'],
      dueAt: data['dueAt'],
      startAt: data['startAt'],
      status: data['status'] ?? 'inbox',
      completedAt: data['completedAt'],
      createdAt: data['createdAt'] ?? Timestamp.now(),
      updatedAt: data['updatedAt'] ?? Timestamp.now(),
      version: data['version'] ?? 1,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'ownerUid': ownerUid,
      'title': title,
      'notes': notes,
      'projectId': projectId,
      'tags': tags,
      'priority': priority,
      'estimateMin': estimateMin,
      'actualMin': actualMin,
      'dueAt': dueAt,
      'startAt': startAt,
      'status': status,
      'completedAt': completedAt,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'version': version,
    };
  }

  Task toEntity() {
    return Task(
      id: id,
      ownerUid: ownerUid,
      title: title,
      notes: notes,
      projectId: projectId,
      tags: tags,
      priority: _parsePriority(priority),
      estimateMin: estimateMin,
      actualMin: actualMin,
      dueAt: dueAt?.toDate(),
      startAt: startAt?.toDate(),
      status: _parseStatus(status),
      completedAt: completedAt?.toDate(),
      createdAt: createdAt.toDate(),
      updatedAt: updatedAt.toDate(),
      version: version,
    );
  }

  static TaskDto fromEntity(Task task) {
    return TaskDto(
      id: task.id,
      ownerUid: task.ownerUid,
      title: task.title,
      notes: task.notes,
      projectId: task.projectId,
      tags: task.tags,
      priority: task.priority.name,
      estimateMin: task.estimateMin,
      actualMin: task.actualMin,
      dueAt: task.dueAt != null ? Timestamp.fromDate(task.dueAt!) : null,
      startAt: task.startAt != null ? Timestamp.fromDate(task.startAt!) : null,
      status: task.status.name,
      completedAt: task.completedAt != null ? Timestamp.fromDate(task.completedAt!) : null,
      createdAt: Timestamp.fromDate(task.createdAt),
      updatedAt: Timestamp.fromDate(task.updatedAt),
      version: task.version,
    );
  }

  static TaskPriority _parsePriority(String priority) {
    switch (priority) {
      case 'high':
        return TaskPriority.high;
      case 'low':
        return TaskPriority.low;
      default:
        return TaskPriority.medium;
    }
  }

  static TaskStatus _parseStatus(String status) {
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

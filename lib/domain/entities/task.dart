enum TaskStatus {
  inbox,
  scheduled,
  completed,
  archived,
}

enum TaskPriority {
  low,
  medium,
  high,
}

class Task {
  final String id;
  final String ownerUid;
  final String title;
  final String? notes;
  final String? projectId;
  final List<String> tags;
  final TaskPriority priority;
  final int? estimateMin;
  final int? actualMin;
  final DateTime? dueAt;
  final DateTime? startAt;
  final TaskStatus status;
  final DateTime? completedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int version;

  const Task({
    required this.id,
    required this.ownerUid,
    required this.title,
    this.notes,
    this.projectId,
    this.tags = const [],
    this.priority = TaskPriority.medium,
    this.estimateMin,
    this.actualMin,
    this.dueAt,
    this.startAt,
    this.status = TaskStatus.inbox,
    this.completedAt,
    required this.createdAt,
    required this.updatedAt,
    this.version = 1,
  });

  bool get isCompleted => status == TaskStatus.completed;
  bool get isScheduled => status == TaskStatus.scheduled;
  bool get isOverdue => dueAt != null && dueAt!.isBefore(DateTime.now()) && !isCompleted;
  bool get isDueToday {
    if (dueAt == null) return false;
    final now = DateTime.now();
    return dueAt!.year == now.year && 
           dueAt!.month == now.month && 
           dueAt!.day == now.day;
  }

  Task copyWith({
    String? id,
    String? ownerUid,
    String? title,
    String? notes,
    String? projectId,
    List<String>? tags,
    TaskPriority? priority,
    int? estimateMin,
    int? actualMin,
    DateTime? dueAt,
    DateTime? startAt,
    TaskStatus? status,
    DateTime? completedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? version,
  }) {
    return Task(
      id: id ?? this.id,
      ownerUid: ownerUid ?? this.ownerUid,
      title: title ?? this.title,
      notes: notes ?? this.notes,
      projectId: projectId ?? this.projectId,
      tags: tags ?? this.tags,
      priority: priority ?? this.priority,
      estimateMin: estimateMin ?? this.estimateMin,
      actualMin: actualMin ?? this.actualMin,
      dueAt: dueAt ?? this.dueAt,
      startAt: startAt ?? this.startAt,
      status: status ?? this.status,
      completedAt: completedAt ?? this.completedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      version: version ?? this.version,
    );
  }
}

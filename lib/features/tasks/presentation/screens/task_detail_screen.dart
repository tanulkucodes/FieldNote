import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fieldnote/core/constants/app_colors.dart';
import 'package:fieldnote/core/constants/app_dimensions.dart';
import 'package:fieldnote/domain/entities/task.dart';
import 'package:fieldnote/features/tasks/presentation/providers/task_providers.dart';
import 'package:fieldnote/features/tasks/presentation/widgets/edit_task_dialog.dart';

class TaskDetailScreen extends ConsumerWidget {
  final Task task;

  const TaskDetailScreen({super.key, required this.task});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('タスク詳細'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => EditTaskDialog(task: task),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Row(
              children: [
                Checkbox(
                  value: task.isCompleted,
                  onChanged: (value) {
                    if (value == true) {
                      ref.read(tasksProvider.notifier).completeTask(task.id);
                    }
                  },
                ),
                Expanded(
                  child: Text(
                    task.title,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacing24),
            
            // Status badge
            _buildInfoRow(
              context,
              icon: Icons.info_outline,
              label: 'ステータス',
              child: Chip(
                label: Text(_getStatusText(task.status)),
                backgroundColor: _getStatusColor(task.status).withOpacity(0.1),
                side: BorderSide(color: _getStatusColor(task.status)),
              ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            
            // Priority
            _buildInfoRow(
              context,
              icon: Icons.flag_outlined,
              label: '優先度',
              child: Chip(
                label: Text(_getPriorityText(task.priority)),
                backgroundColor: _getPriorityColor(task.priority).withOpacity(0.1),
                side: BorderSide(color: _getPriorityColor(task.priority)),
              ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            
            // Notes
            if (task.notes != null && task.notes!.isNotEmpty) ...[
              _buildInfoRow(
                context,
                icon: Icons.notes,
                label: 'メモ',
                child: Text(
                  task.notes!,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              const SizedBox(height: AppDimensions.spacing16),
            ],
            
            // Estimate
            if (task.estimateMin != null) ...[
              _buildInfoRow(
                context,
                icon: Icons.schedule,
                label: '予想時間',
                child: Text(
                  '${task.estimateMin}分',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              const SizedBox(height: AppDimensions.spacing16),
            ],
            
            // Due date
            if (task.dueAt != null) ...[
              _buildInfoRow(
                context,
                icon: Icons.calendar_today,
                label: '締切',
                child: Text(
                  task.dueAt!.toLocal().toString().split(' ')[0],
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: task.isOverdue ? AppColors.red : null,
                  ),
                ),
              ),
              const SizedBox(height: AppDimensions.spacing16),
            ],
            
            // Start time
            if (task.startAt != null) ...[
              _buildInfoRow(
                context,
                icon: Icons.play_arrow,
                label: '開始時刻',
                child: Text(
                  '${task.startAt!.toLocal().toString().split(' ')[0]} ${task.startAt!.hour}:${task.startAt!.minute.toString().padLeft(2, '0')}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              const SizedBox(height: AppDimensions.spacing16),
            ],
            
            // Tags
            if (task.tags.isNotEmpty) ...[
              _buildInfoRow(
                context,
                icon: Icons.label_outline,
                label: 'タグ',
                child: Wrap(
                  spacing: AppDimensions.spacing8,
                  runSpacing: AppDimensions.spacing8,
                  children: task.tags.map((tag) => Chip(
                    label: Text(tag),
                    backgroundColor: AppColors.sky.withOpacity(0.1),
                    side: const BorderSide(color: AppColors.sky),
                  )).toList(),
                ),
              ),
              const SizedBox(height: AppDimensions.spacing16),
            ],
            
            // Completed at
            if (task.completedAt != null) ...[
              _buildInfoRow(
                context,
                icon: Icons.check_circle_outline,
                label: '完了日時',
                child: Text(
                  task.completedAt!.toLocal().toString().split('.')[0],
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              const SizedBox(height: AppDimensions.spacing16),
            ],
            
            const Divider(),
            const SizedBox(height: AppDimensions.spacing16),
            
            // Metadata
            _buildInfoRow(
              context,
              icon: Icons.access_time,
              label: '作成日時',
              child: Text(
                task.createdAt.toLocal().toString().split('.')[0],
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
            const SizedBox(height: AppDimensions.spacing8),
            _buildInfoRow(
              context,
              icon: Icons.update,
              label: '更新日時',
              child: Text(
                task.updatedAt.toLocal().toString().split('.')[0],
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(AppDimensions.spacing16),
        child: Row(
          children: [
            if (!task.isCompleted)
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    ref.read(tasksProvider.notifier).completeTask(task.id);
                    Navigator.of(context).pop();
                  },
                  icon: const Icon(Icons.check),
                  label: const Text('完了にする'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.emerald,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            if (!task.isCompleted) const SizedBox(width: AppDimensions.spacing8),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => EditTaskDialog(task: task),
                  );
                },
                icon: const Icon(Icons.edit),
                label: const Text('編集'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Widget child,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: AppColors.neutral600),
        const SizedBox(width: AppDimensions.spacing8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.neutral600,
                ),
              ),
              const SizedBox(height: AppDimensions.spacing4),
              child,
            ],
          ),
        ),
      ],
    );
  }

  String _getStatusText(TaskStatus status) {
    switch (status) {
      case TaskStatus.inbox:
        return '受信箱';
      case TaskStatus.scheduled:
        return 'スケジュール済み';
      case TaskStatus.completed:
        return '完了';
      case TaskStatus.archived:
        return 'アーカイブ';
    }
  }

  Color _getStatusColor(TaskStatus status) {
    switch (status) {
      case TaskStatus.inbox:
        return AppColors.neutral500;
      case TaskStatus.scheduled:
        return AppColors.sky;
      case TaskStatus.completed:
        return AppColors.emerald;
      case TaskStatus.archived:
        return AppColors.neutral400;
    }
  }

  String _getPriorityText(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.low:
        return '低';
      case TaskPriority.medium:
        return '中';
      case TaskPriority.high:
        return '高';
    }
  }

  Color _getPriorityColor(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.low:
        return AppColors.emerald;
      case TaskPriority.medium:
        return AppColors.orange;
      case TaskPriority.high:
        return AppColors.red;
    }
  }
}

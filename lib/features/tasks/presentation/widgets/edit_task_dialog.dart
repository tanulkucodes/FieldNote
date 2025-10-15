import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fieldnote/core/constants/app_colors.dart';
import 'package:fieldnote/core/constants/app_dimensions.dart';
import 'package:fieldnote/domain/entities/task.dart';
import 'package:fieldnote/features/tasks/presentation/providers/task_providers.dart';

class EditTaskDialog extends ConsumerStatefulWidget {
  final Task task;

  const EditTaskDialog({super.key, required this.task});

  @override
  ConsumerState<EditTaskDialog> createState() => _EditTaskDialogState();
}

class _EditTaskDialogState extends ConsumerState<EditTaskDialog> {
  late final TextEditingController _titleController;
  late final TextEditingController _notesController;
  late final TextEditingController _tagsController;
  final _formKey = GlobalKey<FormState>();
  
  late TaskPriority _priority;
  late int? _estimateMin;
  late DateTime? _dueAt;
  late DateTime? _startAt;
  late TaskStatus _status;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task.title);
    _notesController = TextEditingController(text: widget.task.notes);
    _tagsController = TextEditingController(text: widget.task.tags.join(', '));
    _priority = widget.task.priority;
    _estimateMin = widget.task.estimateMin;
    _dueAt = widget.task.dueAt;
    _startAt = widget.task.startAt;
    _status = widget.task.status;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _notesController.dispose();
    _tagsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 500, maxHeight: 700),
        padding: const EdgeInsets.all(AppDimensions.spacing24),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'タスクを編集',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.spacing24),
              
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFormField(
                        controller: _titleController,
                        decoration: const InputDecoration(
                          labelText: 'タイトル *',
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'タイトルを入力してください';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: AppDimensions.spacing16),
                      
                      TextFormField(
                        controller: _notesController,
                        decoration: const InputDecoration(
                          labelText: 'メモ',
                        ),
                        maxLines: 3,
                      ),
                      const SizedBox(height: AppDimensions.spacing16),
                      
                      Text(
                        '優先度',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: AppDimensions.spacing8),
                      SegmentedButton<TaskPriority>(
                        segments: const [
                          ButtonSegment(value: TaskPriority.low, label: Text('低')),
                          ButtonSegment(value: TaskPriority.medium, label: Text('中')),
                          ButtonSegment(value: TaskPriority.high, label: Text('高')),
                        ],
                        selected: {_priority},
                        onSelectionChanged: (Set<TaskPriority> newSelection) {
                          setState(() => _priority = newSelection.first);
                        },
                      ),
                      const SizedBox(height: AppDimensions.spacing16),
                      
                      Text(
                        'ステータス',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: AppDimensions.spacing8),
                      SegmentedButton<TaskStatus>(
                        segments: const [
                          ButtonSegment(value: TaskStatus.inbox, label: Text('受信箱')),
                          ButtonSegment(value: TaskStatus.scheduled, label: Text('予定')),
                          ButtonSegment(value: TaskStatus.completed, label: Text('完了')),
                        ],
                        selected: {_status},
                        onSelectionChanged: (Set<TaskStatus> newSelection) {
                          setState(() => _status = newSelection.first);
                        },
                      ),
                      const SizedBox(height: AppDimensions.spacing16),
                      
                      TextFormField(
                        initialValue: _estimateMin?.toString(),
                        decoration: const InputDecoration(
                          labelText: '予想時間 (分)',
                        ),
                        keyboardType: TextInputType.number,
                        onChanged: (value) {
                          _estimateMin = int.tryParse(value);
                        },
                      ),
                      const SizedBox(height: AppDimensions.spacing16),
                      
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.calendar_today),
                        title: Text(_dueAt == null 
                          ? '締切日を選択' 
                          : '締切: ${_dueAt!.toLocal().toString().split(' ')[0]}'),
                        trailing: _dueAt != null
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () => setState(() => _dueAt = null),
                            )
                          : null,
                        onTap: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: _dueAt ?? DateTime.now(),
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(const Duration(days: 365)),
                          );
                          if (date != null) {
                            setState(() => _dueAt = date);
                          }
                        },
                      ),
                      
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.schedule),
                        title: Text(_startAt == null 
                          ? '開始時刻を選択' 
                          : '開始: ${_startAt!.toLocal().toString().split(' ')[0]} ${_startAt!.hour}:${_startAt!.minute.toString().padLeft(2, '0')}'),
                        trailing: _startAt != null
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () => setState(() => _startAt = null),
                            )
                          : null,
                        onTap: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: _startAt ?? DateTime.now(),
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(const Duration(days: 365)),
                          );
                          if (date != null) {
                            final time = await showTimePicker(
                              context: context,
                              initialTime: TimeOfDay.fromDateTime(_startAt ?? DateTime.now()),
                            );
                            if (time != null) {
                              setState(() {
                                _startAt = DateTime(
                                  date.year, date.month, date.day,
                                  time.hour, time.minute,
                                );
                              });
                            }
                          }
                        },
                      ),
                      const SizedBox(height: AppDimensions.spacing16),
                      
                      TextFormField(
                        controller: _tagsController,
                        decoration: const InputDecoration(
                          labelText: 'タグ',
                          hintText: '例：営業, 重要 (カンマ区切り)',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: AppDimensions.spacing24),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: _handleDelete,
                    icon: const Icon(Icons.delete, color: AppColors.red),
                    label: const Text('削除', style: TextStyle(color: AppColors.red)),
                  ),
                  Row(
                    children: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('キャンセル'),
                      ),
                      const SizedBox(width: AppDimensions.spacing8),
                      ElevatedButton(
                        onPressed: _handleSubmit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.purple,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('保存'),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleSubmit() async {
    if (_formKey.currentState!.validate()) {
      final tags = _tagsController.text
          .split(',')
          .map((t) => t.trim())
          .where((t) => t.isNotEmpty)
          .toList();

      final updatedTask = widget.task.copyWith(
        title: _titleController.text,
        notes: _notesController.text.isEmpty ? null : _notesController.text,
        tags: tags,
        priority: _priority,
        status: _status,
        estimateMin: _estimateMin,
        dueAt: _dueAt,
        startAt: _startAt,
        completedAt: _status == TaskStatus.completed && widget.task.completedAt == null
            ? DateTime.now()
            : widget.task.completedAt,
      );

      await ref.read(tasksProvider.notifier).updateTask(updatedTask);

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('タスクを更新しました')),
        );
      }
    }
  }

  void _handleDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('タスクを削除'),
        content: const Text('このタスクを削除してもよろしいですか？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('キャンセル'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.red),
            child: const Text('削除'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(tasksProvider.notifier).deleteTask(widget.task.id);
      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('タスクを削除しました')),
        );
      }
    }
  }
}

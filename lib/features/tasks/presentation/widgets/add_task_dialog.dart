import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fieldnote/core/constants/app_colors.dart';
import 'package:fieldnote/core/constants/app_dimensions.dart';
import 'package:fieldnote/domain/entities/task.dart';
import 'package:fieldnote/features/tasks/presentation/providers/task_providers.dart';

class AddTaskDialog extends ConsumerStatefulWidget {
  const AddTaskDialog({super.key});

  @override
  ConsumerState<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends ConsumerState<AddTaskDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _notesController = TextEditingController();
  final _tagsController = TextEditingController();
  
  TaskPriority _priority = TaskPriority.medium;
  int? _estimateMin;
  DateTime? _dueAt;
  DateTime? _startAt;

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
                    'タスクを追加',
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
                      // Title
                      TextFormField(
                        controller: _titleController,
                        decoration: const InputDecoration(
                          labelText: 'タイトル *',
                          hintText: '例：顧客デモ準備',
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'タイトルを入力してください';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: AppDimensions.spacing16),
                      
                      // Notes
                      TextFormField(
                        controller: _notesController,
                        decoration: const InputDecoration(
                          labelText: 'メモ',
                          hintText: '詳細を入力...',
                        ),
                        maxLines: 3,
                      ),
                      const SizedBox(height: AppDimensions.spacing16),
                      
                      // Priority
                      Text(
                        '優先度',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: AppDimensions.spacing8),
                      SegmentedButton<TaskPriority>(
                        segments: const [
                          ButtonSegment(
                            value: TaskPriority.low,
                            label: Text('低'),
                          ),
                          ButtonSegment(
                            value: TaskPriority.medium,
                            label: Text('中'),
                          ),
                          ButtonSegment(
                            value: TaskPriority.high,
                            label: Text('高'),
                          ),
                        ],
                        selected: {_priority},
                        onSelectionChanged: (Set<TaskPriority> newSelection) {
                          setState(() {
                            _priority = newSelection.first;
                          });
                        },
                      ),
                      const SizedBox(height: AppDimensions.spacing16),
                      
                      // Estimate
                      TextFormField(
                        decoration: const InputDecoration(
                          labelText: '予想時間 (分)',
                          hintText: '例：60',
                        ),
                        keyboardType: TextInputType.number,
                        onChanged: (value) {
                          _estimateMin = int.tryParse(value);
                        },
                      ),
                      const SizedBox(height: AppDimensions.spacing16),
                      
                      // Due date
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
                      
                      // Start time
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
                                  date.year,
                                  date.month,
                                  date.day,
                                  time.hour,
                                  time.minute,
                                );
                              });
                            }
                          }
                        },
                      ),
                      const SizedBox(height: AppDimensions.spacing16),
                      
                      // Tags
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
              
              // Actions
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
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
                    child: const Text('追加'),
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

      await ref.read(tasksProvider.notifier).addTask(
        title: _titleController.text,
        notes: _notesController.text.isEmpty ? null : _notesController.text,
        tags: tags,
        priority: _priority,
        estimateMin: _estimateMin,
        dueAt: _dueAt,
        startAt: _startAt,
      );

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('タスクを追加しました')),
        );
      }
    }
  }
}

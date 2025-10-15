import 'package:flutter/material.dart';
import 'package:fieldnote/core/constants/app_colors.dart';
import 'package:fieldnote/core/constants/app_dimensions.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('タスク'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppDimensions.spacing16),
        children: [
          // Unscheduled Tasks Section
          Text(
            '未スケジュールのタスク',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: AppDimensions.spacing12),
          _TaskCard(
            title: '顧客Aデモ準備',
            description: 'スライド更新とプロダクトデモ',
            duration: '90分',
            deadline: '17 Eki',
            tags: const ['顧客A', 'demo'],
            tagColors: const [AppColors.sky, AppColors.red],
          ),
          const SizedBox(height: AppDimensions.spacing12),
          _TaskCard(
            title: '週次同期ミーティング',
            description: '',
            duration: '60分',
            deadline: '',
            tags: const ['ürün geliştirme', 'toplantı'],
            tagColors: const [AppColors.emerald, AppColors.orange],
          ),
          const SizedBox(height: AppDimensions.spacing24),
          
          // Scheduled Tasks Section
          Text(
            '計画済みタスク',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: AppDimensions.spacing12),
          _TaskCard(
            title: 'バックエンドAPIリファクタリング',
            description: '認証サービスモジュール化',
            duration: '120分',
            deadline: '18 Eki',
            tags: const ['dev', 'backend'],
            tagColors: const [AppColors.purple, AppColors.orange],
            isScheduled: true,
          ),
          const SizedBox(height: AppDimensions.spacing12),
          _TaskCard(
            title: 'ブログ投稿：AIと生産性',
            description: '下書き準備、編集、ビジュアル追加',
            duration: '75分',
            deadline: '19 Eki',
            tags: const ['içerik', 'yazı'],
            tagColors: const [AppColors.sky, AppColors.emerald],
            isScheduled: true,
          ),
          const SizedBox(height: AppDimensions.spacing12),
          _TaskCard(
            title: '月次レポート準備',
            description: '',
            duration: '45分',
            deadline: '20 Eki',
            tags: const ['顧客A', 'rapor', 'admin'],
            tagColors: const [AppColors.sky, AppColors.orange, AppColors.emerald],
            isScheduled: true,
          ),
        ],
      ),
    );
  }
}

class _TaskCard extends StatelessWidget {
  final String title;
  final String description;
  final String duration;
  final String deadline;
  final List<String> tags;
  final List<Color> tagColors;
  final bool isScheduled;

  const _TaskCard({
    required this.title,
    required this.description,
    required this.duration,
    required this.deadline,
    required this.tags,
    required this.tagColors,
    this.isScheduled = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Checkbox(
                  value: false,
                  onChanged: (value) {},
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      if (description.isNotEmpty) ...[
                        const SizedBox(height: AppDimensions.spacing4),
                        Text(
                          description,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.neutral600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacing12),
            Wrap(
              spacing: AppDimensions.spacing8,
              runSpacing: AppDimensions.spacing8,
              children: [
                if (duration.isNotEmpty)
                  _InfoChip(
                    icon: Icons.schedule,
                    label: duration,
                    color: AppColors.neutral500,
                  ),
                if (deadline.isNotEmpty)
                  _InfoChip(
                    icon: Icons.calendar_today,
                    label: deadline,
                    color: AppColors.red,
                  ),
                ...List.generate(
                  tags.length,
                  (index) => _TagChip(
                    label: tags[index],
                    color: tagColors[index],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _InfoChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spacing8,
        vertical: AppDimensions.spacing4,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: AppDimensions.spacing4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  final String label;
  final Color color;

  const _TagChip({
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spacing8,
        vertical: AppDimensions.spacing4,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: color,
        ),
      ),
    );
  }
}

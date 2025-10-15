import 'package:flutter/material.dart';
import 'package:fieldnote/core/constants/app_colors.dart';
import 'package:fieldnote/core/constants/app_dimensions.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'FieldNote',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            Text(
              '思考せずに計画する生産性アシスタント',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Metrics Row
            Row(
              children: [
                Expanded(
                  child: _MetricCard(
                    label: '今日完了',
                    value: '0',
                    icon: Icons.check_circle_outline,
                    color: AppColors.emerald,
                  ),
                ),
                const SizedBox(width: AppDimensions.spacing12),
                Expanded(
                  child: _MetricCard(
                    label: '計画済み',
                    value: '2',
                    icon: Icons.schedule,
                    color: AppColors.sky,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacing12),
            Row(
              children: [
                Expanded(
                  child: _MetricCard(
                    label: '集中スコア',
                    value: '87/100',
                    icon: Icons.track_changes,
                    color: AppColors.purple,
                  ),
                ),
                const SizedBox(width: AppDimensions.spacing12),
                Expanded(
                  child: _MetricCard(
                    label: '集中時間',
                    value: '3h',
                    icon: Icons.trending_up,
                    color: AppColors.orange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacing24),
            
            // Quick Add
            Text(
              'クイック追加',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: AppDimensions.spacing12),
            TextField(
              decoration: InputDecoration(
                hintText: '例：明日10:00 顧客デモ 60分 #営業',
                prefixIcon: const Icon(Icons.add_task),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {},
                ),
              ),
            ),
            const SizedBox(height: AppDimensions.spacing24),
            
            // Daily Insights
            Text(
              '今日のインサイト',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: AppDimensions.spacing12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppDimensions.spacing16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppDimensions.spacing12),
                      decoration: BoxDecoration(
                        color: AppColors.emerald.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                      ),
                      child: const Icon(
                        Icons.lightbulb_outline,
                        color: AppColors.emerald,
                      ),
                    ),
                    const SizedBox(width: AppDimensions.spacing16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '午前9:30-11:30の間が最も生産的です。深い作業はこの時間帯に行いましょう。',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: AppDimensions.spacing8),
                          Text(
                            '09:34',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _MetricCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                Container(
                  padding: const EdgeInsets.all(AppDimensions.spacing8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                  ),
                  child: Icon(
                    icon,
                    size: AppDimensions.iconMedium,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacing8),
            Text(
              value,
              style: Theme.of(context).textTheme.displaySmall,
            ),
          ],
        ),
      ),
    );
  }
}

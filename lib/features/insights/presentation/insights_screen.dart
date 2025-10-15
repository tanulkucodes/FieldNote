import 'package:flutter/material.dart';
import 'package:fieldnote/core/constants/app_colors.dart';
import 'package:fieldnote/core/constants/app_dimensions.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('インサイト'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppDimensions.spacing16),
        children: [
          // Today's Performance
          Text(
            '今日のパフォーマンス',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: AppDimensions.spacing12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.spacing16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '集中スコア',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Text(
                        '87/100',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: AppColors.purple,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.spacing8),
                  LinearProgressIndicator(
                    value: 0.87,
                    backgroundColor: AppColors.neutral200,
                    color: AppColors.purple,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  const SizedBox(height: AppDimensions.spacing12),
                  Text(
                    '今日は3つの深い作業ブロックを完了し、コンテキストスイッチが少なかったです。',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.spacing24),
          
          // Productive Time Windows
          Text(
            '生産的な時間帯',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: AppDimensions.spacing12),
          _TimeWindowCard(
            label: '深い作業',
            time: '09:30 - 11:30',
            efficiency: 0.89,
            tags: const ['dev', '執筆', '分析'],
            tagColors: const [AppColors.purple, AppColors.emerald, AppColors.sky],
          ),
          const SizedBox(height: AppDimensions.spacing12),
          _TimeWindowCard(
            label: 'コミュニケーション',
            time: '14:00 - 16:00',
            efficiency: 0.76,
            tags: const ['ミーティング', '営業', 'チーム'],
            tagColors: const [AppColors.orange, AppColors.red, AppColors.emerald],
          ),
          const SizedBox(height: AppDimensions.spacing12),
          _TimeWindowCard(
            label: '軽作業',
            time: '16:30 - 17:30',
            efficiency: 0.82,
            tags: const ['管理', 'レポート', 'メール'],
            tagColors: const [AppColors.emerald, AppColors.orange, AppColors.sky],
          ),
          const SizedBox(height: AppDimensions.spacing24),
          
          // Weekly Trend
          Text(
            '週間トレンド',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: AppDimensions.spacing12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.spacing16),
              child: Column(
                children: [
                  SizedBox(
                    height: 150,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _TrendBar(label: '月', value: 75, height: 75),
                        _TrendBar(label: '火', value: 100, height: 100),
                        _TrendBar(label: '水', value: 50, height: 50),
                        _TrendBar(label: '木', value: 85, height: 85),
                        _TrendBar(label: '金', value: 90, height: 90),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.spacing24),
          
          // Focus Sessions
          Text(
            '集中セッション',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: AppDimensions.spacing12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.spacing16),
              child: Column(
                children: [
                  SizedBox(
                    height: 150,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _BarChart(label: '月', value: 1.8, maxValue: 3.6),
                        _BarChart(label: '火', value: 3.5, maxValue: 3.6),
                        _BarChart(label: '水', value: 1.2, maxValue: 3.6),
                        _BarChart(label: '木', value: 2.4, maxValue: 3.6),
                        _BarChart(label: '金', value: 2.8, maxValue: 3.6),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimeWindowCard extends StatelessWidget {
  final String label;
  final String time;
  final double efficiency;
  final List<String> tags;
  final List<Color> tagColors;

  const _TimeWindowCard({
    required this.label,
    required this.time,
    required this.efficiency,
    required this.tags,
    required this.tagColors,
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
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text(
                  '${(efficiency * 100).toInt()}%',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.emerald,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacing4),
            Text(
              time,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: AppDimensions.spacing12),
            LinearProgressIndicator(
              value: efficiency,
              backgroundColor: AppColors.neutral200,
              color: AppColors.emerald,
              minHeight: 6,
              borderRadius: BorderRadius.circular(3),
            ),
            const SizedBox(height: AppDimensions.spacing12),
            Wrap(
              spacing: AppDimensions.spacing8,
              children: List.generate(
                tags.length,
                (index) => Chip(
                  label: Text(
                    tags[index],
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: tagColors[index],
                    ),
                  ),
                  backgroundColor: tagColors[index].withOpacity(0.1),
                  side: BorderSide(color: tagColors[index].withOpacity(0.3)),
                  padding: EdgeInsets.zero,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrendBar extends StatelessWidget {
  final String label;
  final double value;
  final double height;

  const _TrendBar({
    required this.label,
    required this.value,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          value.toInt().toString(),
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: AppDimensions.spacing4),
        Container(
          width: 40,
          height: height,
          decoration: BoxDecoration(
            color: AppColors.purple,
            borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
          ),
        ),
        const SizedBox(height: AppDimensions.spacing8),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _BarChart extends StatelessWidget {
  final String label;
  final double value;
  final double maxValue;

  const _BarChart({
    required this.label,
    required this.value,
    required this.maxValue,
  });

  @override
  Widget build(BuildContext context) {
    final height = (value / maxValue) * 120;
    
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          value.toStringAsFixed(1),
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: AppDimensions.spacing4),
        Container(
          width: 40,
          height: height,
          decoration: BoxDecoration(
            color: AppColors.neutral900,
            borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
          ),
        ),
        const SizedBox(height: AppDimensions.spacing8),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

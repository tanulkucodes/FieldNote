import 'package:flutter/material.dart';
import 'package:fieldnote/core/constants/app_colors.dart';
import 'package:fieldnote/core/constants/app_dimensions.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('スケジュール'),
        actions: [
          TextButton.icon(
            icon: const Icon(Icons.auto_awesome),
            label: const Text('週を計画'),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Week Selector
          Container(
            padding: const EdgeInsets.all(AppDimensions.spacing16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _DayButton(label: '土', day: 14, isSelected: true),
                _DayButton(label: '日', day: 15),
                _DayButton(label: '月', day: 16),
                _DayButton(label: '火', day: 17),
                _DayButton(label: '水', day: 18),
                _DayButton(label: '木', day: 19),
                _DayButton(label: '金', day: 20),
              ],
            ),
          ),
          const Divider(height: 1),
          
          // Time Slots
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(AppDimensions.spacing16),
              children: [
                _TimeSlot(time: '8:00'),
                _TimeSlot(time: '9:00'),
                _TimeSlot(time: '10:00'),
                _TimeSlot(time: '11:00'),
                _TimeSlot(time: '12:00'),
                _TimeSlot(time: '13:00'),
                _TimeSlot(time: '14:00'),
                _TimeSlot(time: '15:00'),
                _TimeSlot(time: '16:00'),
                _TimeSlot(time: '17:00'),
                _TimeSlot(time: '18:00'),
                _TimeSlot(time: '19:00'),
                const SizedBox(height: AppDimensions.spacing24),
                Center(
                  child: Text(
                    'タスクをドラッグして時間を変更できます',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DayButton extends StatelessWidget {
  final String label;
  final int day;
  final bool isSelected;

  const _DayButton({
    required this.label,
    required this.day,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: AppDimensions.spacing4),
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.purple : Colors.transparent,
            borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
            border: Border.all(
              color: isSelected ? AppColors.purple : AppColors.neutral300,
            ),
          ),
          child: Center(
            child: Text(
              day.toString(),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: isSelected ? Colors.white : AppColors.textPrimaryLight,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _TimeSlot extends StatelessWidget {
  final String time;

  const _TimeSlot({required this.time});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      margin: const EdgeInsets.only(bottom: AppDimensions.spacing8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 60,
            child: Text(
              time,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: AppColors.neutral200,
                    width: 1,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

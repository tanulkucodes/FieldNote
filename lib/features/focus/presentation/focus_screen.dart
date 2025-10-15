import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fieldnote/core/constants/app_colors.dart';
import 'package:fieldnote/core/constants/app_dimensions.dart';
import 'package:fieldnote/features/focus/presentation/providers/focus_providers.dart';
import 'package:fieldnote/features/focus/presentation/widgets/focus_timer_widget.dart';

class FocusScreen extends ConsumerStatefulWidget {
  const FocusScreen({super.key});

  @override
  ConsumerState<FocusScreen> createState() => _FocusScreenState();
}

class _FocusScreenState extends ConsumerState<FocusScreen> {
  int selectedDuration = 25; // minutes

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(focusProvider);
    final isTimerActive = session.state != FocusState.idle;

    return Scaffold(
      appBar: AppBar(
        title: const Text('集中モード'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppDimensions.spacing24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isTimerActive) ...[
              // Show timer when active
              const FocusTimerWidget(),
            ] else ...[
              // Show duration selector when idle
              Text(
                '時間',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppDimensions.spacing24),
              
              // Duration Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _DurationButton(
                    label: '15分',
                    minutes: 15,
                    isSelected: selectedDuration == 15,
                    onTap: () => setState(() => selectedDuration = 15),
                  ),
                  _DurationButton(
                    label: '25分',
                    minutes: 25,
                    isSelected: selectedDuration == 25,
                    onTap: () => setState(() => selectedDuration = 25),
                  ),
                  _DurationButton(
                    label: '45分',
                    minutes: 45,
                    isSelected: selectedDuration == 45,
                    onTap: () => setState(() => selectedDuration = 45),
                  ),
                  _DurationButton(
                    label: '90分',
                    minutes: 90,
                    isSelected: selectedDuration == 90,
                    onTap: () => setState(() => selectedDuration = 90),
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.spacing32),
              
              // Custom Duration Slider
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spacing24),
                child: Column(
                  children: [
                    Text(
                      '$selectedDuration分',
                      style: Theme.of(context).textTheme.displayMedium?.copyWith(
                        color: AppColors.purple,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.spacing16),
                    Slider(
                      value: selectedDuration.toDouble(),
                      min: 5,
                      max: 120,
                      divisions: 23,
                      activeColor: AppColors.purple,
                      onChanged: (value) {
                        setState(() => selectedDuration = value.toInt());
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimensions.spacing48),
              
              // Start Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    ref.read(focusProvider.notifier).setDuration(selectedDuration);
                    ref.read(focusProvider.notifier).start();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.purple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.play_arrow, size: 28),
                      const SizedBox(width: AppDimensions.spacing8),
                      Text(
                        '開始',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppDimensions.spacing24),
              
              // Info Text
              Container(
                padding: const EdgeInsets.all(AppDimensions.spacing16),
                decoration: BoxDecoration(
                  color: AppColors.sky.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.info_outline,
                      color: AppColors.sky,
                      size: 20,
                    ),
                    const SizedBox(width: AppDimensions.spacing12),
                    Expanded(
                      child: Text(
                        '通知は消音され、深い作業のためにタイマーが開始されます',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.sky,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _DurationButton extends StatelessWidget {
  final String label;
  final int minutes;
  final bool isSelected;
  final VoidCallback onTap;

  const _DurationButton({
    required this.label,
    required this.minutes,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.spacing16,
          vertical: AppDimensions.spacing12,
        ),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.purple : Colors.transparent,
          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
          border: Border.all(
            color: isSelected ? AppColors.purple : AppColors.neutral300,
            width: 2,
          ),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: isSelected ? Colors.white : AppColors.textPrimaryLight,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

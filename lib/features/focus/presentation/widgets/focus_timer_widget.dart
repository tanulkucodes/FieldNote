import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fieldnote/core/constants/app_colors.dart';
import 'package:fieldnote/core/constants/app_dimensions.dart';
import 'package:fieldnote/features/focus/presentation/providers/focus_providers.dart';

class FocusTimerWidget extends ConsumerWidget {
  const FocusTimerWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(focusProvider);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Circular Progress
        SizedBox(
          width: 250,
          height: 250,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Background circle
              SizedBox(
                width: 250,
                height: 250,
                child: CircularProgressIndicator(
                  value: session.progress,
                  strokeWidth: 12,
                  backgroundColor: AppColors.neutral200,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    _getColorForState(session.state),
                  ),
                ),
              ),
              // Time display
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    session.formattedTime,
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      fontSize: 48,
                      fontWeight: FontWeight.w600,
                      color: _getColorForState(session.state),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.spacing8),
                  Text(
                    _getStateText(session.state),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.neutral600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppDimensions.spacing48),
        
        // Controls
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (session.state == FocusState.idle) ...[
              _buildControlButton(
                context,
                icon: Icons.play_arrow,
                label: '開始',
                color: AppColors.purple,
                onPressed: () => ref.read(focusProvider.notifier).start(),
              ),
            ] else if (session.state == FocusState.running) ...[
              _buildControlButton(
                context,
                icon: Icons.pause,
                label: '一時停止',
                color: AppColors.orange,
                onPressed: () => ref.read(focusProvider.notifier).pause(),
              ),
              const SizedBox(width: AppDimensions.spacing16),
              _buildControlButton(
                context,
                icon: Icons.stop,
                label: '停止',
                color: AppColors.red,
                onPressed: () => ref.read(focusProvider.notifier).stop(),
              ),
            ] else if (session.state == FocusState.paused) ...[
              _buildControlButton(
                context,
                icon: Icons.play_arrow,
                label: '再開',
                color: AppColors.purple,
                onPressed: () => ref.read(focusProvider.notifier).resume(),
              ),
              const SizedBox(width: AppDimensions.spacing16),
              _buildControlButton(
                context,
                icon: Icons.stop,
                label: '停止',
                color: AppColors.red,
                onPressed: () => ref.read(focusProvider.notifier).stop(),
              ),
            ] else if (session.state == FocusState.completed) ...[
              _buildControlButton(
                context,
                icon: Icons.refresh,
                label: 'リセット',
                color: AppColors.emerald,
                onPressed: () => ref.read(focusProvider.notifier).reset(),
              ),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildControlButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 28),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.spacing24,
          vertical: AppDimensions.spacing16,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
        ),
      ),
    );
  }

  Color _getColorForState(FocusState state) {
    switch (state) {
      case FocusState.idle:
        return AppColors.neutral400;
      case FocusState.running:
        return AppColors.purple;
      case FocusState.paused:
        return AppColors.orange;
      case FocusState.completed:
        return AppColors.emerald;
    }
  }

  String _getStateText(FocusState state) {
    switch (state) {
      case FocusState.idle:
        return '準備完了';
      case FocusState.running:
        return '集中中...';
      case FocusState.paused:
        return '一時停止';
      case FocusState.completed:
        return '完了！';
    }
  }
}

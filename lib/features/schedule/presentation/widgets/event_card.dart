import 'package:flutter/material.dart';
import 'package:fieldnote/core/constants/app_colors.dart';
import 'package:fieldnote/core/constants/app_dimensions.dart';
import 'package:fieldnote/domain/entities/event.dart';

class EventCard extends StatelessWidget {
  final Event event;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const EventCard({
    super.key,
    required this.event,
    this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppDimensions.spacing8),
        padding: const EdgeInsets.all(AppDimensions.spacing12),
        decoration: BoxDecoration(
          color: _getSourceColor(event.source).withOpacity(0.1),
          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
          border: Border(
            left: BorderSide(
              color: _getSourceColor(event.source),
              width: 4,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  _getSourceIcon(event.source),
                  size: 16,
                  color: _getSourceColor(event.source),
                ),
                const SizedBox(width: AppDimensions.spacing8),
                Expanded(
                  child: Text(
                    event.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacing4),
            Row(
              children: [
                Icon(
                  Icons.access_time,
                  size: 14,
                  color: AppColors.neutral600,
                ),
                const SizedBox(width: AppDimensions.spacing4),
                Text(
                  '${_formatTime(event.startAt)} - ${_formatTime(event.endAt)}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.neutral600,
                  ),
                ),
                const SizedBox(width: AppDimensions.spacing8),
                Text(
                  '${event.durationMin}分',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.neutral600,
                  ),
                ),
              ],
            ),
            if (event.description != null && event.description!.isNotEmpty) ...[
              const SizedBox(height: AppDimensions.spacing4),
              Text(
                event.description!,
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }

  Color _getSourceColor(EventSource source) {
    switch (source) {
      case EventSource.fieldnote:
        return AppColors.purple;
      case EventSource.google:
        return AppColors.sky;
      case EventSource.manual:
        return AppColors.emerald;
    }
  }

  IconData _getSourceIcon(EventSource source) {
    switch (source) {
      case EventSource.fieldnote:
        return Icons.task_alt;
      case EventSource.google:
        return Icons.calendar_today;
      case EventSource.manual:
        return Icons.event;
    }
  }
}

class DraggableEventCard extends StatelessWidget {
  final Event event;
  final VoidCallback? onTap;

  const DraggableEventCard({
    super.key,
    required this.event,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return LongPressDraggable<Event>(
      data: event,
      feedback: Material(
        elevation: 4,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
        child: SizedBox(
          width: 300,
          child: EventCard(event: event),
        ),
      ),
      childWhenDragging: Opacity(
        opacity: 0.3,
        child: EventCard(event: event, onTap: onTap),
      ),
      child: EventCard(event: event, onTap: onTap),
    );
  }
}

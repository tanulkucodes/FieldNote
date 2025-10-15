import 'package:freezed_annotation/freezed_annotation.dart';

part 'event.freezed.dart';

enum EventSource {
  fieldnote,
  google,
  manual,
}

@freezed
class Event with _$Event {
  const factory Event({
    required String id,
    required String ownerUid,
    String? taskId,
    String? calendarId,
    required String title,
    String? description,
    required DateTime startAt,
    required DateTime endAt,
    @Default(EventSource.fieldnote) EventSource source,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Event;
  
  const Event._();
  
  int get durationMin => endAt.difference(startAt).inMinutes;
  bool get isAllDay => startAt.hour == 0 && startAt.minute == 0 && 
                       endAt.hour == 23 && endAt.minute == 59;
}

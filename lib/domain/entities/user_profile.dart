import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile.freezed.dart';

@freezed
class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String uid,
    required String email,
    String? displayName,
    String? photoUrl,
    @Default('Asia/Tokyo') String timezone,
    @Default(WorkHours()) WorkHours workHours,
    @Default([]) List<TimeWindow> focusWindows,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _UserProfile;
}

@freezed
class WorkHours with _$WorkHours {
  const factory WorkHours({
    @Default('09:00') String startTime,
    @Default('18:00') String endTime,
    @Default([1, 2, 3, 4, 5]) List<int> workDays, // 1=Monday, 7=Sunday
  }) = _WorkHours;
}

@freezed
class TimeWindow with _$TimeWindow {
  const factory TimeWindow({
    required String label,
    required String startTime,
    required String endTime,
    @Default(0.0) double efficiency,
  }) = _TimeWindow;
}

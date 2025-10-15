import 'package:freezed_annotation/freezed_annotation.dart';

part 'daily_metric.freezed.dart';

@freezed
class DailyMetric with _$DailyMetric {
  const factory DailyMetric({
    required String id, // format: uid_yyyyMMdd
    required String ownerUid,
    required DateTime date,
    @Default(0) int completedCount,
    @Default(0) int focusMin,
    @Default(0) int contextSwitch,
    @Default(0) int overdueDebt,
    @Default(0.0) double score, // 0-100
    String? summary,
    required DateTime createdAt,
  }) = _DailyMetric;
}

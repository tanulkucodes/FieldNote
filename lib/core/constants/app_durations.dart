class AppDurations {
  AppDurations._();
  
  // Animation Durations
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
  
  // Focus Durations
  static const Duration focus15min = Duration(minutes: 15);
  static const Duration focus25min = Duration(minutes: 25);
  static const Duration focus45min = Duration(minutes: 45);
  static const Duration focus90min = Duration(minutes: 90);
  
  // Cache Durations
  static const Duration cacheShort = Duration(minutes: 5);
  static const Duration cacheMedium = Duration(minutes: 30);
  static const Duration cacheLong = Duration(hours: 24);
  
  // Sync Intervals
  static const Duration syncInterval = Duration(minutes: 15);
  static const Duration metricsInterval = Duration(hours: 1);
}

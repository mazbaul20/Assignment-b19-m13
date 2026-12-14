class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'TaskFlow';
  static const String appTagline = 'Manage tasks & stay notified';

  // Padding & Spacing
  static const double paddingXS = 6.0;
  static const double paddingSM = 12.0;
  static const double paddingMD = 16.0;
  static const double paddingLG = 24.0;
  static const double paddingXL = 32.0;

  // Border Radius
  static const double radiusSM = 8.0; // Priority & Status Badges
  static const double radiusMD = 12.0; // TextFields, Buttons & Cards
  static const double radiusLG = 16.0; // FAB & Notification Banner
  static const double radiusFull = 999.0; // Filter Chips (All, Pending, Completed)

  // Component Heights & Sizes
  static const double buttonHeight = 50.0;
  static const double inputHeight = 52.0;
  static const double iconSizeSM = 18.0;
  static const double iconSizeMD = 22.0;
  static const double iconSizeLG = 36.0;

  // Task Priority Keys
  static const String priorityLow = 'Low';
  static const String priorityMedium = 'Medium';
  static const String priorityHigh = 'High';

  // Task Filter Keys
  static const String filterAll = 'All';
  static const String filterPending = 'Pending';
  static const String filterCompleted = 'Completed';
}

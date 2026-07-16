/// Duration constants used throughout the application
class AppDurations {
  AppDurations._();

  // Animation durations
  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationNormal = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);

  // Timer durations
  static const Duration autoSlideInterval = Duration(seconds: 3);

  // Page transition duration
  static const Duration pageTransition = animationFast;
}


import 'package:flutter/widgets.dart';

/// Responsive utilities to replicate React's vw/vh pattern
class Responsive {
  /// Get viewport width
  static double vw(BuildContext context, double percentage) {
    return MediaQuery.of(context).size.width * (percentage / 100);
  }

  /// Get viewport height
  static double vh(BuildContext context, double percentage) {
    return MediaQuery.of(context).size.height * (percentage / 100);
  }

  /// Get clamped viewport width with max constraint
  /// Example: clampedVw(context, 14, 70) means 14vw but max 70px
  static double clampedVw(BuildContext context, double vwSize, double maxPixels) {
    final calculated = vw(context, vwSize);
    return calculated > maxPixels ? maxPixels : calculated;
  }

  /// Get clamped viewport height with max constraint
  static double clampedVh(BuildContext context, double vhSize, double maxPixels) {
    final calculated = vh(context, vhSize);
    return calculated > maxPixels ? maxPixels : calculated;
  }

  /// Check if screen is small (mobile)
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < 640;
  }

  /// Check if screen is tablet or larger
  static bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.width >= 640;
  }

  /// Get responsive value based on screen size
  static T responsiveValue<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
  }) {
    if (isTablet(context) && tablet != null) {
      return tablet;
    }
    return mobile;
  }

  /// Get responsive font size with vw and max pixels
  static double responsiveFontSize(
    BuildContext context,
    double vwSize,
    double smPixels,
    double maxPixels,
  ) {
    if (isMobile(context)) {
      return clampedVw(context, vwSize, maxPixels);
    }
    return smPixels;
  }

  /// Get responsive spacing with vw and sm pixels
  static double responsiveSpacing(
    BuildContext context,
    double vwSize,
    double smPixels,
  ) {
    if (isMobile(context)) {
      return vw(context, vwSize);
    }
    return smPixels;
  }
}

/// Extension methods for easier access
extension ResponsiveContext on BuildContext {
  double vw(double percentage) => Responsive.vw(this, percentage);
  double vh(double percentage) => Responsive.vh(this, percentage);
  double clampedVw(double vwSize, double maxPixels) => 
      Responsive.clampedVw(this, vwSize, maxPixels);
  double clampedVh(double vhSize, double maxPixels) => 
      Responsive.clampedVh(this, vhSize, maxPixels);
  bool get isMobile => Responsive.isMobile(this);
  bool get isTablet => Responsive.isTablet(this);
  
  T responsiveValue<T>({required T mobile, T? tablet}) =>
      Responsive.responsiveValue(this, mobile: mobile, tablet: tablet);
      
  double responsiveFontSize(double vwSize, double smPixels, double maxPixels) =>
      Responsive.responsiveFontSize(this, vwSize, smPixels, maxPixels);
      
  double responsiveSpacing(double vwSize, double smPixels) =>
      Responsive.responsiveSpacing(this, vwSize, smPixels);
}

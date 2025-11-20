import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'utils/breakpoints.dart';
import 'utils/responsive_type.dart';

/// Core class for responsive functionality
class ResponsiveScreen {
  static ResponsiveBreakpoints _breakpoints = ResponsiveBreakpoints.defaultBreakpoints;

  /// Initialize ResponsiveScreen with custom breakpoints
  static void init({
    ResponsiveBreakpoints? breakpoints,
  }) {
    _breakpoints = breakpoints ?? ResponsiveBreakpoints.defaultBreakpoints;
  }

  /// Get current breakpoints
  static ResponsiveBreakpoints get breakpoints => _breakpoints;

  /// Check if current screen is mobile
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < _breakpoints.mobileMax;
  }

  /// Check if current screen is tablet
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= _breakpoints.mobileMax && width < _breakpoints.tabletMax;
  }

  /// Check if current screen is desktop
  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= _breakpoints.tabletMax;
  }

  /// Get current responsive type
  static ResponsiveType getType(BuildContext context) {
    if (isDesktop(context)) return ResponsiveType.desktop;
    if (isTablet(context)) return ResponsiveType.tablet;
    return ResponsiveType.mobile;
  }

  /// Get responsive value based on screen size
  static T value<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    required T desktop,
  }) {
    if (isDesktop(context)) return desktop;
    if (isTablet(context)) return tablet ?? mobile;
    return mobile;
  }

  /// Get screen width
  static double width(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  /// Get screen height
  static double height(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }
}
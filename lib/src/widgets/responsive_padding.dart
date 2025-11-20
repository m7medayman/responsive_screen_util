import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../responsive_screen.dart';

/// Predefined responsive padding values
class ResponsivePadding {
  /// Small padding
  static EdgeInsets small(BuildContext context) {
    return EdgeInsets.all(
      ResponsiveScreen.value(
        context,
        mobile: 8.w,
        tablet: 12.w,
        desktop: 16.w,
      ),
    );
  }

  /// Medium padding
  static EdgeInsets medium(BuildContext context) {
    return EdgeInsets.all(
      ResponsiveScreen.value(
        context,
        mobile: 16.w,
        tablet: 20.w,
        desktop: 24.w,
      ),
    );
  }

  /// Large padding
  static EdgeInsets large(BuildContext context) {
    return EdgeInsets.all(
      ResponsiveScreen.value(
        context,
        mobile: 24.w,
        tablet: 32.w,
        desktop: 40.w,
      ),
    );
  }

  /// Custom responsive padding
  static EdgeInsets custom(
    BuildContext context, {
    required double mobile,
    double? tablet,
    required double desktop,
  }) {
    return EdgeInsets.all(
      ResponsiveScreen.value(
        context,
        mobile: mobile.w,
        tablet: tablet?.w,
        desktop: desktop.w,
      ),
    );
  }
}
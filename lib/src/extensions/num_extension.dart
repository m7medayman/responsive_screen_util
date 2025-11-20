import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../responsive_screen.dart';

/// Extension on num for responsive sizing
extension ResponsiveNum on num {
  /// Responsive width
  double get myW => ScreenUtil().setWidth(this);

  /// Responsive height
  double get myH => ScreenUtil().setHeight(this);

  /// Responsive font size
  double get mySp => ScreenUtil().setSp(this);

  /// Responsive radius
  double get myR => ScreenUtil().radius(this);

  /// Get responsive value
  double myResponsive(
    BuildContext context, {
    double? tablet,
    required double desktop,
  }) {
    return ResponsiveScreen.value(
      context,
      mobile: toDouble(),
      tablet: tablet,
      desktop: desktop,
    );
  }
}

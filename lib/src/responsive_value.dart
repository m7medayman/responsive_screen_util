import 'package:flutter/material.dart';
import 'responsive_screen.dart';

/// Helper class for responsive values
class ResponsiveValue<T> {
  final T mobile;
  final T? tablet;
  final T desktop;

  const ResponsiveValue({
    required this.mobile,
    this.tablet,
    required this.desktop,
  });

  /// Get value based on current screen size
  T getValue(BuildContext context) {
    return ResponsiveScreen.value(
      context,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );
  }
}
import 'package:flutter/material.dart';
import 'package:responsive_screen_util/responsive_screen_util.dart';

/// Widget builder for responsive layouts
class ResponsiveBuilder extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;

  const ResponsiveBuilder({
    Key? key,
    required this.mobile,
    this.tablet,
    required this.desktop,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (ResponsiveScreen.isDesktop(context)) return desktop;
    if (ResponsiveScreen.isTablet(context)) return tablet ?? mobile;
    return mobile;
  }
}

/// Builder that provides ResponsiveType
class ResponsiveTypeBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, ResponsiveType type) builder;

  const ResponsiveTypeBuilder({
    Key? key,
    required this.builder,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final type = ResponsiveScreen.getType(context);
    return builder(context, type);
  }
}
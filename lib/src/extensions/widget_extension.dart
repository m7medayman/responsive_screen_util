import 'package:flutter/material.dart';
import '../responsive_screen.dart';

/// Extension on Widget for responsive helpers
extension ResponsiveWidget on Widget {
  /// Show widget only on mobile
  Widget onlyMobile(BuildContext context) {
    return ResponsiveScreen.isMobile(context) ? this : const SizedBox.shrink();
  }

  /// Show widget only on tablet
  Widget onlyTablet(BuildContext context) {
    return ResponsiveScreen.isTablet(context) ? this : const SizedBox.shrink();
  }

  /// Show widget only on desktop
  Widget onlyDesktop(BuildContext context) {
    return ResponsiveScreen.isDesktop(context) ? this : const SizedBox.shrink();
  }
}
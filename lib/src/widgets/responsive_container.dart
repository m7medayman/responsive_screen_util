import 'package:flutter/material.dart';
import '../responsive_screen.dart';

/// Container with max width constraints for better desktop layout
class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final double? mobileMaxWidth;
  final double? tabletMaxWidth;
  final double? desktopMaxWidth;
  final EdgeInsetsGeometry? padding;
  final AlignmentGeometry alignment;

  const ResponsiveContainer({
    Key? key,
    required this.child,
    this.mobileMaxWidth,
    this.tabletMaxWidth = 700,
    this.desktopMaxWidth = 1200,
    this.padding,
    this.alignment = Alignment.center,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final maxWidth = ResponsiveScreen.value(
      context,
      mobile: mobileMaxWidth ?? double.infinity,
      tablet: tabletMaxWidth,
      desktop: desktopMaxWidth,
    );

    return Align(
      alignment: alignment,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth?? double.infinity),
        child: Padding(
          padding: padding ?? EdgeInsets.zero,
          child: child,
        ),
      ),
    );
  }
}
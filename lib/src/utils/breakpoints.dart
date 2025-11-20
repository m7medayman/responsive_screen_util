/// Configuration class for responsive breakpoints
class ResponsiveBreakpoints {
  final double mobileMax;
  final double tabletMax;

  const ResponsiveBreakpoints({
    this.mobileMax = 600,
    this.tabletMax = 1024,
  });

  /// Default breakpoints
  static const ResponsiveBreakpoints defaultBreakpoints = ResponsiveBreakpoints();

  /// Material Design breakpoints
  static const ResponsiveBreakpoints material = ResponsiveBreakpoints(
    mobileMax: 600,
    tabletMax: 840,
  );

  /// Bootstrap-like breakpoints
  static const ResponsiveBreakpoints bootstrap = ResponsiveBreakpoints(
    mobileMax: 768,
    tabletMax: 992,
  );
}
/// Enum representing device types
enum ResponsiveType {
  mobile,
  tablet,
  desktop,
}

extension ResponsiveTypeExtension on ResponsiveType {
  bool get isMobile => this == ResponsiveType.mobile;
  bool get isTablet => this == ResponsiveType.tablet;
  bool get isDesktop => this == ResponsiveType.desktop;
}
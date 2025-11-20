library responsive_screen_util;

// Core functionality
export 'src/responsive_screen.dart';
export 'src/responsive_builder.dart';
export 'src/responsive_value.dart';

// Extensions
export 'src/extensions/num_extension.dart';
export 'src/extensions/widget_extension.dart';

// Widgets
export 'src/widgets/responsive_flex.dart';
export 'src/widgets/responsive_padding.dart';
export 'src/widgets/responsive_container.dart';

// Utils
export 'src/utils/breakpoints.dart';
export 'src/utils/responsive_type.dart';

// Re-export flutter_screenutil for convenience
// Note: the package 'flutter_screenutil' is not referenced here to avoid a missing-URI compile error.
// If you want to re-export flutter_screenutil, add it to your pubspec.yaml dependencies:
//   flutter_screenutil: ^<version>
// and then uncomment the following line:
//
// export 'package:flutter_screenutil/flutter_screenutil.dart';
RESPONSIVE SCREEN UTIL - QUICK REFERENCE

=== SETUP ===

Import:
import 'package:responsive_screen_util/responsive_screen_util.dart';

Initialize in main.dart:
void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      builder: (context, child) {
        ResponsiveScreen.init();
        return MaterialApp(home: HomePage());
      },
    );
  }
}

---

=== CORE CLASS: ResponsiveScreen ===

METHOD: ResponsiveScreen.init()
WHAT: Initialize responsive screen with custom or default breakpoints
INPUT: {ResponsiveBreakpoints? breakpoints}
USAGE:
  ResponsiveScreen.init();
  ResponsiveScreen.init(breakpoints: ResponsiveBreakpoints.material);
  ResponsiveScreen.init(breakpoints: ResponsiveBreakpoints(mobileMax: 768, tabletMax: 1200));
RETURNS: void

METHOD: ResponsiveScreen.isMobile(context)
WHAT: Check if current screen width is mobile size (< 600px by default)
INPUT: BuildContext context
USAGE:
  if (ResponsiveScreen.isMobile(context)) {
    return MobileLayout();
  }
RETURNS: bool (true if mobile, false otherwise)

METHOD: ResponsiveScreen.isTablet(context)
WHAT: Check if current screen width is tablet size (600px - 1024px by default)
INPUT: BuildContext context
USAGE:
  if (ResponsiveScreen.isTablet(context)) {
    return TabletLayout();
  }
RETURNS: bool (true if tablet, false otherwise)

METHOD: ResponsiveScreen.isDesktop(context)
WHAT: Check if current screen width is desktop size (> 1024px by default)
INPUT: BuildContext context
USAGE:
  if (ResponsiveScreen.isDesktop(context)) {
    return DesktopLayout();
  }
RETURNS: bool (true if desktop, false otherwise)

METHOD: ResponsiveScreen.getType(context)
WHAT: Get current device type as an enum value
INPUT: BuildContext context
USAGE:
  ResponsiveType type = ResponsiveScreen.getType(context);
  if (type == ResponsiveType.mobile) { }
  if (type.isMobile) { }
  if (type.isTablet) { }
  if (type.isDesktop) { }
RETURNS: ResponsiveType (mobile, tablet, or desktop)

METHOD: ResponsiveScreen.value<T>(context, {mobile, tablet, desktop})
WHAT: Return different values based on screen size
INPUT: BuildContext context, required T mobile, T? tablet, required T desktop
USAGE:
  int columns = ResponsiveScreen.value(
    context,
    mobile: 1,
    tablet: 2,
    desktop: 3,
  );
  
  double padding = ResponsiveScreen.value(
    context,
    mobile: 8,
    desktop: 16,
  );
  
  Widget logo = ResponsiveScreen.value(
    context,
    mobile: SmallLogo(),
    desktop: LargeLogo(),
  );
RETURNS: Generic type T (whatever you pass in)

METHOD: ResponsiveScreen.width(context)
WHAT: Get screen width in pixels
INPUT: BuildContext context
USAGE:
  double screenWidth = ResponsiveScreen.width(context);
  if (ResponsiveScreen.width(context) > 1000) { }
RETURNS: double (screen width in pixels)

METHOD: ResponsiveScreen.height(context)
WHAT: Get screen height in pixels
INPUT: BuildContext context
USAGE:
  double screenHeight = ResponsiveScreen.height(context);
RETURNS: double (screen height in pixels)

---

=== CLASS: ResponsiveBreakpoints ===

WHAT: Configuration class for setting breakpoint sizes

CONSTRUCTORS:
  ResponsiveBreakpoints()
  ResponsiveBreakpoints({double mobileMax = 600, double tabletMax = 1024})

PRESETS:
  ResponsiveBreakpoints.defaultBreakpoints  // Mobile < 600, Tablet 600-1024
  ResponsiveBreakpoints.material           // Mobile < 600, Tablet 600-840
  ResponsiveBreakpoints.bootstrap          // Mobile < 768, Tablet 768-992

PROPERTIES:
  double mobileMax      // Width threshold for mobile
  double tabletMax      // Width threshold for tablet

USAGE:
  ResponsiveScreen.init(breakpoints: ResponsiveBreakpoints.material);
  
  ResponsiveScreen.init(
    breakpoints: ResponsiveBreakpoints(
      mobileMax: 480,
      tabletMax: 1280,
    ),
  );

---

=== ENUM: ResponsiveType ===

WHAT: Enum representing device type (mobile, tablet, desktop)

VALUES:
  ResponsiveType.mobile
  ResponsiveType.tablet
  ResponsiveType.desktop

EXTENSIONS:
  type.isMobile    // Returns bool
  type.isTablet    // Returns bool
  type.isDesktop   // Returns bool

USAGE:
  ResponsiveType type = ResponsiveScreen.getType(context);
  switch (type) {
    case ResponsiveType.mobile:
      return MobileView();
    case ResponsiveType.tablet:
      return TabletView();
    case ResponsiveType.desktop:
      return DesktopView();
  }

---

=== WIDGET: ResponsiveBuilder ===

WHAT: Widget that shows different child based on screen size

CONSTRUCTOR:
  ResponsiveBuilder({
    required Widget mobile,
    Widget? tablet,
    required Widget desktop,
  })

PARAMETERS:
  mobile (required)   - Widget to show on mobile
  tablet (optional)   - Widget to show on tablet (defaults to mobile if not provided)
  desktop (required)  - Widget to show on desktop

USAGE:
  ResponsiveBuilder(
    mobile: ListView(children: items),
    tablet: GridView.count(crossAxisCount: 2, children: items),
    desktop: GridView.count(crossAxisCount: 4, children: items),
  )
  
  ResponsiveBuilder(
    mobile: Text('Mobile View'),
    desktop: Text('Desktop View'),
  )
  
  ResponsiveBuilder(
    mobile: IconButton(icon: Icon(Icons.menu)),
    desktop: NavigationBar(),
  )

RETURNS: Widget (appropriate widget for current screen size)

---

=== WIDGET: ResponsiveTypeBuilder ===

WHAT: Builder widget that provides device type to builder function

CONSTRUCTOR:
  ResponsiveTypeBuilder({
    required Widget Function(BuildContext, ResponsiveType) builder,
  })

PARAMETERS:
  builder - Function that receives context and ResponsiveType, returns Widget

USAGE:
  ResponsiveTypeBuilder(
    builder: (context, type) {
      if (type == ResponsiveType.mobile) return MobileView();
      if (type == ResponsiveType.tablet) return TabletView();
      return DesktopView();
    },
  )
  
  ResponsiveTypeBuilder(
    builder: (context, type) => type.isMobile ? SmallCard() : LargeCard(),
  )

RETURNS: Widget (appropriate widget for current screen size)

---

=== WIDGET: ResponsiveFlex ===

WHAT: Widget that automatically switches between Column (mobile) and Row (tablet/desktop)

CONSTRUCTOR:
  ResponsiveFlex({
    required List<Widget> children,
    MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
    CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.center,
    MainAxisSize mainAxisSize = MainAxisSize.max,
  })

PARAMETERS:
  children (required)           - List of widgets to display
  mainAxisAlignment (optional)  - How to align children along main axis
  crossAxisAlignment (optional) - How to align children along cross axis
  mainAxisSize (optional)       - Whether to occupy max space or min space

USAGE:
  ResponsiveFlex(
    children: [
      Icon(Icons.home),
      Icon(Icons.search),
      Icon(Icons.person),
    ],
  )
  
  ResponsiveFlex(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Logo(),
      SearchBar(),
      ProfileButton(),
    ],
  )
  
  ResponsiveFlex(
    children: [
      Expanded(child: TextField()),
      SizedBox(width: 16.myW),
      Expanded(child: TextField()),
    ],
  )

RETURNS: Widget (Column on mobile, Row on tablet/desktop)

---

=== WIDGET: ResponsiveContainer ===

WHAT: Container with max-width constraints for better desktop layouts

CONSTRUCTOR:
  ResponsiveContainer({
    required Widget child,
    double? mobileMaxWidth,
    double? tabletMaxWidth = 700,
    double? desktopMaxWidth = 1200,
    EdgeInsetsGeometry? padding,
    AlignmentGeometry alignment = Alignment.center,
  })

PARAMETERS:
  child (required)          - Widget to wrap
  mobileMaxWidth (optional) - Max width on mobile (default: infinity)
  tabletMaxWidth (optional) - Max width on tablet (default: 700)
  desktopMaxWidth (optional)- Max width on desktop (default: 1200)
  padding (optional)        - Padding around child
  alignment (optional)      - How to align child (default: center)

USAGE:
  ResponsiveContainer(
    child: Content(),
  )
  
  ResponsiveContainer(
    desktopMaxWidth: 1000,
    padding: EdgeInsets.all(16.myW),
    child: Article(),
  )
  
  ResponsiveContainer(
    mobileMaxWidth: double.infinity,
    tabletMaxWidth: 800,
    desktopMaxWidth: 1200,
    padding: ResponsivePadding.large(context),
    child: PageContent(),
  )

RETURNS: Widget (constrained container)

---

=== CLASS: ResponsivePadding ===

WHAT: Helper class with predefined responsive padding values

STATIC METHOD: small(context)
WHAT: Small padding that varies by device (8.myW / 12.myW / 16.myW)
USAGE:
  Container(padding: ResponsivePadding.small(context))
RETURNS: EdgeInsets

STATIC METHOD: medium(context)
WHAT: Medium padding that varies by device (16.myW / 20.myW / 24.myW)
USAGE:
  Container(padding: ResponsivePadding.medium(context))
RETURNS: EdgeInsets

STATIC METHOD: large(context)
WHAT: Large padding that varies by device (24.myW / 32.myW / 40.myW)
USAGE:
  Container(padding: ResponsivePadding.large(context))
RETURNS: EdgeInsets

STATIC METHOD: custom(context, {mobile, tablet, desktop})
WHAT: Custom responsive padding with your own values
INPUT: BuildContext context, double mobile, double? tablet, double desktop
USAGE:
  Container(
    padding: ResponsivePadding.custom(
      context,
      mobile: 10,
      tablet: 15,
      desktop: 20,
    ),
  )
RETURNS: EdgeInsets

---

=== EXTENSION: ResponsiveNum (on num) ===

WHAT: Extensions on numbers for responsive sizing

PROPERTY: .myW
WHAT: Responsive width based on design size
USAGE:
  100.myW        // Returns responsive width value
  200.myW
  0.5.myW
RETURNS: double

PROPERTY: .myH
WHAT: Responsive height based on design size
USAGE:
  100.myH        // Returns responsive height value
  150.myH
RETURNS: double

PROPERTY: .mySp
WHAT: Responsive font size (respects accessibility settings)
USAGE:
  16.mySp        // Returns responsive font size
  14.mySp
  20.mySp
RETURNS: double

PROPERTY: .myR
WHAT: Responsive radius for rounded corners
USAGE:
  8.myR          // Returns responsive radius
  12.myR
  16.myR
RETURNS: double

METHOD: .responsive(context, {tablet, desktop})
WHAT: Get responsive value based on screen size
INPUT: BuildContext context, double? tablet, double desktop
USAGE:
  100.responsive(context, desktop: 200)
  16.responsive(context, tablet: 18, desktop: 20)
RETURNS: double

EXAMPLES:
  Container(
    width: 300.myW,
    height: 200.myH,
    padding: EdgeInsets.all(16.myW),
    child: Text('Hello', style: TextStyle(fontSize: 18.mySp)),
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.myR)),
  )

---

=== EXTENSION: ResponsiveWidget (on Widget) ===

WHAT: Extensions on widgets for conditional visibility

METHOD: .onlyMobile(context)
WHAT: Show widget only on mobile, hide on tablet/desktop
USAGE:
  Icon(Icons.menu).onlyMobile(context)
  HamburgerMenu().onlyMobile(context)
RETURNS: Widget (widget or SizedBox.shrink() if not mobile)

METHOD: .onlyTablet(context)
WHAT: Show widget only on tablet, hide on mobile/desktop
USAGE:
  MediumSidebar().onlyTablet(context)
  TabletFeature().onlyTablet(context)
RETURNS: Widget (widget or SizedBox.shrink() if not tablet)

METHOD: .onlyDesktop(context)
WHAT: Show widget only on desktop, hide on mobile/tablet
USAGE:
  Sidebar().onlyDesktop(context)
  NavigationRail().onlyDesktop(context)
RETURNS: Widget (widget or SizedBox.shrink() if not desktop)

EXAMPLES:
  Column(
    children: [
      Text('Always visible'),
      Icon(Icons.menu).onlyMobile(context),
      Sidebar().onlyDesktop(context),
      Content(),
    ],
  )

---

=== COMPLETE EXAMPLE ===

import 'package:flutter/material.dart';
import 'package:responsive_screen_util/responsive_screen_util.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      builder: (context, child) {
        ResponsiveScreen.init();
        return MaterialApp(home: HomePage());
      },
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Responsive App'),
        leading: Icon(Icons.menu).onlyMobile(context),
      ),
      body: ResponsiveContainer(
        padding: ResponsivePadding.medium(context),
        desktopMaxWidth: 1200,
        child: Column(
          children: [
            ResponsiveBuilder(
              mobile: Text('Mobile', style: TextStyle(fontSize: 24.mySp)),
              desktop: Text('Desktop', style: TextStyle(fontSize: 32.mySp)),
            ),
            SizedBox(height: 20.myH),
            ResponsiveFlex(
              children: [
                _buildCard('Card 1'),
                _buildCard('Card 2'),
                _buildCard('Card 3'),
              ],
            ),
            SizedBox(height: 20.myH),
            GridView.count(
              crossAxisCount: ResponsiveScreen.value(
                context,
                mobile: 1,
                tablet: 2,
                desktop: 3,
              ),
              children: List.generate(6, (i) => _buildCard('Item $i')),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(String title) {
    return Container(
      width: 150.myW,
      height: 120.myH,
      padding: EdgeInsets.all(12.myW),
      margin: EdgeInsets.all(8.myW),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8.myR),
      ),
      child: Text(
        title,
        style: TextStyle(fontSize: 16.mySp),
      ),
    );
  }
}

---
++++++++++++++++++++++++++========================================= for llm 
import 'package:responsive_screen_util/responsive_screen_util.dart';

// INIT
ScreenUtilInit(
  designSize: Size(375, 812),
  builder: (context, child) {
    ResponsiveScreen.init();
    return MaterialApp(home: HomePage());
  },
)

// CORE METHODS
ResponsiveScreen.isMobile(context) → bool
ResponsiveScreen.isTablet(context) → bool
ResponsiveScreen.isDesktop(context) → bool
ResponsiveScreen.getType(context) → ResponsiveType (mobile|tablet|desktop)
ResponsiveScreen.value(context, mobile: T, tablet: T?, desktop: T) → T
ResponsiveScreen.width(context) → double
ResponsiveScreen.height(context) → double

// BREAKPOINTS
ResponsiveScreen.init(breakpoints: ResponsiveBreakpoints.material)
ResponsiveBreakpoints(mobileMax: 600, tabletMax: 1024)

// WIDGETS
ResponsiveBuilder(mobile: W, tablet: W?, desktop: W) → W
ResponsiveTypeBuilder(builder: (ctx, type) → W) → W
ResponsiveFlex(children: [W], mainAxisAlignment, crossAxisAlignment) → Col/Row
ResponsiveContainer(child: W, mobileMaxWidth, tabletMaxWidth: 700, desktopMaxWidth: 1200, padding, alignment)

// PADDING HELPER
ResponsivePadding.small(context)
ResponsivePadding.medium(context)
ResponsivePadding.large(context)
ResponsivePadding.custom(context, mobile: d, tablet: d?, desktop: d)

// EXTENSIONS
100.myW → responsive width
100.myH → responsive height
16.mySp → responsive font size
8.myR → responsive radius
100.responsive(context, tablet: t?, desktop: d) → double
Widget.onlyMobile(context)
Widget.onlyTablet(context)
Widget.onlyDesktop(context)

// QUICK EXAMPLE
ResponsiveBuilder(
  mobile: ListView(...),
  desktop: GridView.count(crossAxisCount: 3, children: items)
)

END OF QUICK REFERENCE

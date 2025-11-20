import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:responsive_screen_util/responsive_screen_util.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        // Initialize ResponsiveScreen
        ResponsiveScreen.init();

        return MaterialApp(
          title: 'Responsive Screen Util Demo',
          theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
          home: const HomePage(),
        );
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Responsive Screen Util')),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          padding: ResponsivePadding.medium(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Device type indicator
              _buildDeviceIndicator(context),

              SizedBox(height: 20.myH),

              // Responsive builder example
              _buildResponsiveBuilderExample(),

              SizedBox(height: 20.myH),

              // Responsive values example
              _buildResponsiveValuesExample(context),

              SizedBox(height: 20.myH),

              // Responsive flex example
              _buildResponsiveFlexExample(),

              SizedBox(height: 20.myH),

              // Extension examples
              _buildExtensionExamples(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDeviceIndicator(BuildContext context) {
    final type = ResponsiveScreen.getType(context);
    final color = type.isMobile
        ? Colors.blue
        : type.isTablet
        ? Colors.orange
        : Colors.green;

    return Container(
      padding: EdgeInsets.all(16.myW),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        border: Border.all(color: color),
        borderRadius: BorderRadius.circular(8.myR),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Current Device: ${type.name.toUpperCase()}',
            style: TextStyle(
              fontSize: 20.mySp,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          SizedBox(height: 8.myH),
          Text(
            'Width: ${ResponsiveScreen.width(context).toStringAsFixed(0)}',
            style: TextStyle(fontSize: 14.mySp),
          ),
        ],
      ),
    );
  }

  Widget _buildResponsiveBuilderExample() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.myW),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Responsive Builder',
              style: TextStyle(fontSize: 18.mySp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12.myH),
            ResponsiveBuilder(
              mobile: _buildColorBox(Colors.blue, 'Mobile Layout'),
              tablet: _buildColorBox(Colors.orange, 'Tablet Layout'),
              desktop: _buildColorBox(Colors.green, 'Desktop Layout'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResponsiveValuesExample(BuildContext context) {
    final fontSize = ResponsiveScreen.value(
      context,
      mobile: 14.mySp,
      tablet: 18.mySp,
      desktop: 22.mySp,
    );

    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.myW),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Responsive Values',
              style: TextStyle(fontSize: 18.mySp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12.myH),
            Text(
              'This text size changes: Mobile(14sp) → Tablet(18sp) → Desktop(22sp)',
              style: TextStyle(fontSize: fontSize),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResponsiveFlexExample() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.myW),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Responsive Flex (Column on Mobile, Row on Tablet/Desktop)',
              style: TextStyle(fontSize: 18.mySp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12.myH),
            ResponsiveFlex(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildColorBox(Colors.red, 'Box 1'),
                _buildColorBox(Colors.green, 'Box 2'),
                _buildColorBox(Colors.blue, 'Box 3'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExtensionExamples(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.myW),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Extension Examples',
              style: TextStyle(fontSize: 18.mySp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12.myH),
            Text(
              'Using .w, .h, .sp extensions:',
              style: TextStyle(fontSize: 14.mySp),
            ),
            SizedBox(height: 8.myH),
            Container(
              width: 200.myW,
              height: 100.myH,
              decoration: BoxDecoration(
                color: Colors.purple.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12.myR),
              ),
              child: Center(
                child: Text(
                  '200.w × 100.h',
                  style: TextStyle(fontSize: 16.mySp),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildColorBox(Color color, String label) {
    return Container(
      width: 100.myW,
      height: 100.myH,
      margin: EdgeInsets.all(8.myW),
      decoration: BoxDecoration(
        color: color.withOpacity(0.3),
        border: Border.all(color: color, width: 2),
        borderRadius: BorderRadius.circular(8.myR),
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14.mySp,
            fontWeight: FontWeight.bold,
            color: color,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

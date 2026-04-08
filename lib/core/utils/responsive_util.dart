import 'package:flutter/material.dart';

enum ScreenType { phone, tablet, desktop }

class AppBreakpoints {
  AppBreakpoints._();

  static const double tablet = 600.0;
  static const double desktop = 1024.0;
}

class ResponsiveUtil {
  ResponsiveUtil._();

  static ScreenType screenTypeOf(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= AppBreakpoints.desktop) return ScreenType.desktop;
    if (width >= AppBreakpoints.tablet) return ScreenType.tablet;
    return ScreenType.phone;
  }

  static bool isTablet(BuildContext context) =>
      screenTypeOf(context) != ScreenType.phone;

  static bool isDesktop(BuildContext context) =>
      screenTypeOf(context) == ScreenType.desktop;

  static int gridColumnCount(BuildContext context) {
    return switch (screenTypeOf(context)) {
      ScreenType.phone => 2,
      ScreenType.tablet => 3,
      ScreenType.desktop => 4,
    };
  }

  static double pagePadding(BuildContext context) {
    return switch (screenTypeOf(context)) {
      ScreenType.phone => 16.0,
      ScreenType.tablet => 32.0,
      ScreenType.desktop => 64.0,
    };
  }

  static double maxContentWidth(BuildContext context) {
    return switch (screenTypeOf(context)) {
      ScreenType.phone => double.infinity,
      ScreenType.tablet => 600.0,
      ScreenType.desktop => 800.0,
    };
  }
}

/// Responsive builder widget — choose layout by breakpoint.
class Responsive extends StatelessWidget {
  const Responsive({
    required this.phone,
    this.tablet,
    this.desktop,
    super.key,
  });

  final Widget phone;
  final Widget? tablet;
  final Widget? desktop;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (_, constraints) {
      if (constraints.maxWidth >= AppBreakpoints.desktop && desktop != null) {
        return desktop!;
      }
      if (constraints.maxWidth >= AppBreakpoints.tablet && tablet != null) {
        return tablet!;
      }
      return phone;
    });
  }
}

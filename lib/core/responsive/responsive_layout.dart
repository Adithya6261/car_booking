import 'package:flutter/material.dart';
import 'screen_sizes.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    if (ScreenSize.isDesktop(context) && desktop != null) {
      return desktop!;
    }

    if (ScreenSize.isTablet(context) && tablet != null) {
      return tablet!;
    }

    return mobile;
  }
}

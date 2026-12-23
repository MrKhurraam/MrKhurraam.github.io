import 'package:flutter/material.dart';

/// Responsive layout breakpoints and helpers for Desktop, Tablet, and Mobile web.
class Responsive {
  Responsive._();

  static const double mobileMax = 680;
  static const double tabletMax = 1080;
  static const double maxContentWidth = 1200;

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < mobileMax;

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= mobileMax && width < tabletMax;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= tabletMax;

  static double horizontalPadding(BuildContext context) {
    if (isMobile(context)) return 20;
    if (isTablet(context)) return 36;
    return 48;
  }

  static double sectionSpacing(BuildContext context) {
    if (isMobile(context)) return 64;
    return 104;
  }
}

/// Centers a section and constrains it to [Responsive.maxContentWidth].
class SectionContainer extends StatelessWidget {
  const SectionContainer({
    super.key,
    required this.child,
    this.verticalPadding,
  });

  final Widget child;
  final double? verticalPadding;

  @override
  Widget build(BuildContext context) {
    final hPad = Responsive.horizontalPadding(context);
    final vPad = verticalPadding ?? Responsive.sectionSpacing(context) / 2;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: Responsive.maxContentWidth),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: hPad, vertical: vPad),
          child: child,
        ),
      ),
    );
  }
}

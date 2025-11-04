import 'package:flutter/material.dart';

import 'package:untitled1/layout_kit/core/foldables/foldable_display.dart';
import 'breakpoints.dart';

extension ResponsiveContext on BuildContext {
  double get screenWidth => MediaQuery.widthOf(this);

  double get screenHeight => MediaQuery.heightOf(this);

  double get smallestDimension => screenWidth < screenHeight ? screenWidth : screenHeight;

  bool get isPhone => smallestDimension < ResponsiveBreakpoints.phoneMaxWidth;

  bool get isTablet =>
      smallestDimension >= ResponsiveBreakpoints.phoneMaxWidth &&
      smallestDimension < ResponsiveBreakpoints.tabletMaxWidth;

  bool get isDesktop => smallestDimension >= ResponsiveBreakpoints.tabletMaxWidth;

  bool get isFoldableDevice => FoldableDisplay.findHingeFeature(this) != null;
}

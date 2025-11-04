import 'dart:ui' as ui;
import 'package:flutter/widgets.dart';

abstract class FoldableDisplay {
  FoldableDisplay._();

  static ui.DisplayFeature? findHingeFeature(BuildContext context) {
    final features = MediaQuery.displayFeaturesOf(context);

    for (final feature in features) {
      if (feature.type == ui.DisplayFeatureType.hinge || feature.type == ui.DisplayFeatureType.fold) {
        return feature;
      }
    }

    return null;
  }

  static int getNumberOfPages(BuildContext context) {
    final hinge = findHingeFeature(context);
    if (hinge == null) return 1;

    return 2;
  }

  static double getHingePositionPercentage(BuildContext context) {
    final hinge = findHingeFeature(context);
    if (hinge == null) return 0.0;

    final screenSize = MediaQuery.sizeOf(context);
    final isVerticalHinge = hinge.bounds.width < hinge.bounds.height;

    if (isVerticalHinge) {
      final hingeCenter = hinge.bounds.left + (hinge.bounds.width / 2);
      return (hingeCenter / screenSize.width) * 100;
    } else {
      final hingeCenter = hinge.bounds.top + (hinge.bounds.height / 2);
      return (hingeCenter / screenSize.height) * 100;
    }
  }

  static List<double> getPagePercentages(BuildContext context) {
    final hinge = findHingeFeature(context);
    if (hinge == null) return [100.0];

    final hingePercentage = getHingePositionPercentage(context);
    final secondPagePercentage = 100.0 - hingePercentage;

    return [hingePercentage, secondPagePercentage];
  }

  static bool isVerticalHinge(BuildContext context) {
    final hinge = findHingeFeature(context);
    if (hinge == null) return false;

    return hinge.bounds.width < hinge.bounds.height;
  }

  static bool isHorizontalHinge(BuildContext context) {
    final hinge = findHingeFeature(context);
    if (hinge == null) return false;

    return hinge.bounds.width >= hinge.bounds.height;
  }
}

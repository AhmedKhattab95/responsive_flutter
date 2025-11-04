import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:untitled1/layout_kit/core/responsive/media_query_extensions.dart';

enum LayoutMode { responsive, adaptive, auto }

class ResponsiveConfig extends ChangeNotifier {
  static ResponsiveConfig? _instance;

  static ResponsiveConfig get instance => _instance ??= ResponsiveConfig._();

  ResponsiveConfig._();

  LayoutMode _layoutMode = LayoutMode.auto;

  LayoutMode get layoutMode => _layoutMode;

  void setLayoutMode(LayoutMode mode) {
    if (_layoutMode != mode) {
      _layoutMode = mode;
      notifyListeners();
    }
  }

  bool shouldUseAdaptive(BuildContext context) {
    switch (_layoutMode) {
      case LayoutMode.adaptive:
        return true;
      case LayoutMode.responsive:
        return false;
      case LayoutMode.auto:
        return context.isFoldableDevice;
    }
  }
}

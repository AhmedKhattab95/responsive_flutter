import 'package:flutter/material.dart';
import 'package:untitled1/layout_kit/core/responsive/media_query_extensions.dart';
import 'package:untitled1/layout_kit/core/config/responsive_config.dart';

enum DeviceType { phone, tablet, desktop }

class AdaptiveLayoutBuilder extends StatelessWidget {
  final Widget Function(BuildContext context) phoneBuilder;
  final Widget Function(BuildContext context)? tabletBuilder;
  final Widget Function(BuildContext context)? desktopBuilder;

  const AdaptiveLayoutBuilder({
    super.key,
    required this.phoneBuilder,
    this.tabletBuilder,
    this.desktopBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ResponsiveConfig.instance,
      builder: (context, child) {
        final config = ResponsiveConfig.instance;
        final deviceType = _getDeviceType(context);

        return _buildLayout(context, deviceType, config.shouldUseAdaptive(context));
      },
    );
  }

  Widget _buildLayout(BuildContext context, DeviceType deviceType, bool isAdaptive) {
    switch (deviceType) {
      case DeviceType.phone:
        return phoneBuilder?.call(context) ?? const SizedBox.shrink();
      case DeviceType.tablet:
        return tabletBuilder?.call(context) ??
               phoneBuilder?.call(context) ??
               const SizedBox.shrink();
      case DeviceType.desktop:
        return desktopBuilder?.call(context) ??
               tabletBuilder?.call(context) ??
               phoneBuilder?.call(context) ??
               const SizedBox.shrink();
    }
  }


  DeviceType _getDeviceType(BuildContext context) {
    if (context.isPhone) return DeviceType.phone;
    if (context.isTablet) return DeviceType.tablet;
    return DeviceType.desktop;
  }
}


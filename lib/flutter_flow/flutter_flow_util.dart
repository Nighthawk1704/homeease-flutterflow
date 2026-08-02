import 'package:flutter/material.dart';

/// Small layout helpers shared across pages, in the spirit of FlutterFlow's
/// `flutter_flow_util.dart`.

/// Coarse device buckets used to pick responsive layouts.
enum DeviceSize { mobile, tablet, desktop }

DeviceSize deviceSizeOf(BuildContext context) {
  final width = MediaQuery.sizeOf(context).width;
  if (width < 600) return DeviceSize.mobile;
  if (width < 1000) return DeviceSize.tablet;
  return DeviceSize.desktop;
}

/// Number of columns for the service grid, so cards keep a comfortable width
/// from phone to desktop instead of stretching.
int serviceGridColumns(BuildContext context) {
  switch (deviceSizeOf(context)) {
    case DeviceSize.mobile:
      return 2;
    case DeviceSize.tablet:
      return 3;
    case DeviceSize.desktop:
      return 4;
  }
}

/// Caps content width on large screens so the layout never sprawls edge to
/// edge on a desktop browser.
const double kMaxContentWidth = 720;

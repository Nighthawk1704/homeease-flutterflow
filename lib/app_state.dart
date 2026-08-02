import 'package:flutter/material.dart';

import 'backend/schema/structs/service_item_struct.dart';

/// Global application state, following FlutterFlow's `FFAppState` convention.
///
/// Holds the service catalog and exposes it to the widget tree via `provider`,
/// so pages read it with `context.watch<FFAppState>()`. Because the catalog is
/// data, adding or repricing a service is a one-line change here — no page or
/// layout edits.
class FFAppState extends ChangeNotifier {
  FFAppState._internal();

  static final FFAppState _instance = FFAppState._internal();
  factory FFAppState() => _instance;

  final List<ServiceItem> _services = const [
    ServiceItem(
      name: 'Cleaning',
      price: 100,
      unit: PriceUnit.service,
      icon: Icons.cleaning_services_rounded,
    ),
    ServiceItem(
      name: 'Plumbing',
      price: 250,
      unit: PriceUnit.service,
      icon: Icons.plumbing_rounded,
    ),
    ServiceItem(
      name: 'Electrical',
      price: 300,
      unit: PriceUnit.service,
      icon: Icons.electrical_services_rounded,
    ),
    ServiceItem(
      name: 'Babysitting',
      price: 100,
      unit: PriceUnit.hour,
      icon: Icons.child_care_rounded,
    ),
  ];

  /// The services shown on the dashboard, in display order.
  List<ServiceItem> get services => List.unmodifiable(_services);
}

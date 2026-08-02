import 'package:flutter/material.dart';

import '../../flutter_flow/flutter_flow_model.dart';
import 'service_catalog_page_widget.dart';

/// Model for [ServiceCatalogPageWidget].
///
/// Owns the grid's scroll controller so the page widget stays declarative and
/// the controller is disposed with the model, per the FlutterFlow pattern.
class ServiceCatalogPageModel
    extends FlutterFlowModel<ServiceCatalogPageWidget> {
  final ScrollController gridController = ScrollController();

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    gridController.dispose();
  }
}

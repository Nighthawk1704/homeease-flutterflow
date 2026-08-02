import 'package:flutter/material.dart';

import '../../flutter_flow/flutter_flow_model.dart';
import 'service_catalog_page_model.dart';

/// The service dashboard — the app's landing page.
///
/// Shows a welcome header and a grid of services (wired in following commits).
class ServiceCatalogPageWidget extends StatefulWidget {
  const ServiceCatalogPageWidget({super.key});

  @override
  State<ServiceCatalogPageWidget> createState() =>
      _ServiceCatalogPageWidgetState();
}

class _ServiceCatalogPageWidgetState extends State<ServiceCatalogPageWidget> {
  late final ServiceCatalogPageModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, ServiceCatalogPageModel.new);
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Center(child: Text('Service Catalog')),
      ),
    );
  }
}

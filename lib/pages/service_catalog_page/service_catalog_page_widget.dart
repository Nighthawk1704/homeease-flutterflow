import 'package:flutter/material.dart';

import '../../flutter_flow/app_metrics.dart';
import '../../flutter_flow/flutter_flow_model.dart';
import '../../flutter_flow/flutter_flow_theme.dart';
import '../../flutter_flow/flutter_flow_util.dart';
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
    final theme = FlutterFlowTheme.of(context);
    return Scaffold(
      backgroundColor: theme.primaryBackground,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: kMaxContentWidth),
            child: ListView(
              controller: _model.gridController,
              padding: AppMetrics.pagePadding,
              children: [
                _buildHeader(theme),
                const SizedBox(height: AppMetrics.space24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(FlutterFlowTheme theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // The single emoji the whole app uses, as the brief asks.
        Text('Welcome to HomeEase! 👋', style: theme.displaySmall),
        const SizedBox(height: AppMetrics.space8),
        Text('What help do you need today?', style: theme.bodyMedium),
      ],
    );
  }
}

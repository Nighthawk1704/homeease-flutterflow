import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../app_state.dart';
import '../../backend/schema/structs/service_item_struct.dart';
import '../../components/service_card/service_card_widget.dart';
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

  /// Opens the booking page for [service], passing its name and price on so the
  /// next page can show them contextually.
  void _openBooking(ServiceItem service) {
    context.pushNamed(
      'BookingPage',
      queryParameters: {
        'serviceName': service.name,
        'servicePrice': service.price.toString(),
        'priceUnit': service.unit.name,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final services = context.watch<FFAppState>().services;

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
                if (services.isEmpty)
                  _buildEmptyState(theme)
                else
                  _buildGrid(services),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGrid(List<ServiceItem> services) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: services.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: serviceGridColumns(context),
        crossAxisSpacing: AppMetrics.gridGutter,
        mainAxisSpacing: AppMetrics.gridGutter,
        // Fixed height so cards stay uniform and never depend on column width.
        mainAxisExtent: 168,
      ),
      itemBuilder: (context, index) {
        final service = services[index];
        return ServiceCardWidget(
          service: service,
          onTap: () => _openBooking(service),
        );
      },
    );
  }

  Widget _buildEmptyState(FlutterFlowTheme theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppMetrics.space24),
      child: Column(
        children: [
          Icon(
            Icons.home_repair_service_outlined,
            size: 40,
            color: theme.secondaryText,
          ),
          const SizedBox(height: AppMetrics.space12),
          Text('No services available right now.', style: theme.titleMedium),
          const SizedBox(height: AppMetrics.space4),
          Text('Please check back a little later.', style: theme.bodyMedium),
        ],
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

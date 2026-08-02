import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../backend/schema/structs/service_item_struct.dart';
import '../../components/booking_success_sheet/booking_success_sheet_widget.dart';
import '../../components/time_slot_tile/time_slot_tile_widget.dart';
import '../../flutter_flow/app_metrics.dart';
import '../../flutter_flow/flutter_flow_model.dart';
import '../../flutter_flow/flutter_flow_theme.dart';
import '../../flutter_flow/flutter_flow_util.dart';
import 'booking_page_model.dart';

/// Slot selection for the service chosen on the dashboard.
///
/// Receives the selected service as page parameters (name, price, unit) so it
/// can show them contextually without reaching back into global state.
class BookingPageWidget extends StatefulWidget {
  const BookingPageWidget({
    super.key,
    required this.serviceName,
    required this.servicePrice,
    required this.priceUnit,
  });

  final String serviceName;
  final int servicePrice;
  final PriceUnit priceUnit;

  @override
  State<BookingPageWidget> createState() => _BookingPageWidgetState();
}

class _BookingPageWidgetState extends State<BookingPageWidget> {
  late final BookingPageModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, BookingPageModel.new);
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
      appBar: AppBar(
        backgroundColor: theme.secondaryBackground,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text('Book a service', style: theme.titleMedium),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: kMaxContentWidth),
            child: ListView(
              padding: AppMetrics.pagePadding,
              children: [
                _buildSummaryBanner(theme),
                const SizedBox(height: AppMetrics.space24),
                Text('Select a Time Slot (Today)', style: theme.headlineMedium),
                const SizedBox(height: AppMetrics.space16),
                ..._buildSlots(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildSlots() {
    final slots = _model.timeSlots;
    return [
      for (var i = 0; i < slots.length; i++) ...[
        if (i > 0) const SizedBox(height: AppMetrics.space12),
        TimeSlotTileWidget(
          label: slots[i],
          onTap: () => _onSlotSelected(slots[i]),
        ),
      ],
    ];
  }

  /// Shows the confirmation sheet for the chosen [slot].
  void _onSlotSelected(String slot) {
    final priceAmount = ServiceItem.formatAmount(widget.servicePrice);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => BookingSuccessSheetWidget(
        serviceName: widget.serviceName,
        timeSlot: slot,
        priceAmount: priceAmount,
        onDismiss: () => Navigator.of(sheetContext).pop(),
        onBackToHome: () {
          Navigator.of(sheetContext).pop();
          context.goNamed('ServiceCatalogPage');
        },
      ),
    );
  }

  Widget _buildSummaryBanner(FlutterFlowTheme theme) {
    final priceLabel =
        ServiceItem.formatPrice(widget.servicePrice, widget.priceUnit);
    return Container(
      padding: const EdgeInsets.all(AppMetrics.space16),
      decoration: BoxDecoration(
        color: theme.primary,
        borderRadius: BorderRadius.circular(AppMetrics.radiusCard),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.serviceName,
            style: theme.titleMedium.copyWith(color: Colors.white),
          ),
          const SizedBox(height: AppMetrics.space4),
          Text(
            priceLabel,
            style: theme.bodyMedium.copyWith(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}

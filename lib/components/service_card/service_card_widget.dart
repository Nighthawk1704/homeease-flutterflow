import 'package:flutter/material.dart';

import '../../backend/schema/structs/service_item_struct.dart';
import '../../flutter_flow/app_metrics.dart';
import '../../flutter_flow/flutter_flow_theme.dart';

/// A tappable catalog card for a single [ServiceItem].
///
/// Presentational and reusable — it renders the service and reports taps
/// upward, leaving navigation to the page. Maps to a FlutterFlow Component.
class ServiceCardWidget extends StatelessWidget {
  const ServiceCardWidget({
    super.key,
    required this.service,
    required this.onTap,
  });

  final ServiceItem service;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final radius = BorderRadius.circular(AppMetrics.radiusCard);

    return Container(
      decoration: BoxDecoration(
        color: theme.secondaryBackground,
        borderRadius: radius,
        border: Border.all(color: theme.alternate),
        boxShadow: AppMetrics.softShadow(Colors.black),
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding: const EdgeInsets.all(AppMetrics.space16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon in a muted per-service tinted chip.
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: theme.serviceTint(service.name),
                    borderRadius: BorderRadius.circular(AppMetrics.radiusTile),
                  ),
                  child: Icon(service.icon, color: theme.primary, size: 24),
                ),
                const Spacer(),
                Text(
                  service.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.titleMedium,
                ),
                const SizedBox(height: AppMetrics.space4),
                // Price sits in a consistent slot so cards align when scanned.
                Text(
                  service.formattedPrice,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.labelMedium.copyWith(color: theme.secondaryText),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

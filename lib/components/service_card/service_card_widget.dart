import 'package:flutter/material.dart';

import '../../backend/schema/structs/service_item_struct.dart';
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
    return Material(
      color: theme.secondaryBackground,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(service.icon, color: theme.primary),
              const SizedBox(height: 12),
              Text(service.name, style: theme.titleMedium),
              const SizedBox(height: 4),
              Text(service.formattedPrice, style: theme.labelMedium),
            ],
          ),
        ),
      ),
    );
  }
}

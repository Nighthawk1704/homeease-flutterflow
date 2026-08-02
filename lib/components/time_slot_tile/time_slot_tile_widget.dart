import 'package:flutter/material.dart';

import '../../flutter_flow/app_metrics.dart';
import '../../flutter_flow/flutter_flow_theme.dart';

/// A full-width, tappable row for a single bookable time slot.
///
/// Renders as `[clock]  10:00 AM - 11:00 AM        Available  ›` so slots read
/// as a scannable list rather than a wall of identical pills.
class TimeSlotTileWidget extends StatelessWidget {
  const TimeSlotTileWidget({
    super.key,
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final radius = BorderRadius.circular(AppMetrics.radiusTile);

    return Material(
      color: theme.secondaryBackground,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: AppMetrics.space16),
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(color: theme.alternate),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: theme.primaryAccent,
                  borderRadius: BorderRadius.circular(AppMetrics.radiusChip),
                ),
                child: Icon(
                  Icons.schedule_rounded,
                  size: 18,
                  color: theme.primary,
                ),
              ),
              const SizedBox(width: AppMetrics.space12),
              Expanded(child: Text(label, style: theme.titleMedium)),
              Text('Available', style: theme.labelMedium),
              const SizedBox(width: AppMetrics.space8),
              Icon(
                Icons.chevron_right_rounded,
                color: theme.secondaryText,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../flutter_flow/app_metrics.dart';
import '../../flutter_flow/flutter_flow_theme.dart';
import '../../flutter_flow/flutter_flow_widgets.dart';

/// Confirmation shown as a modal bottom sheet after a slot is chosen.
///
/// Displays the exact success message from the brief and offers two exits:
/// dismiss (stay on the booking page) or return to the dashboard.
class BookingSuccessSheetWidget extends StatelessWidget {
  const BookingSuccessSheetWidget({
    super.key,
    required this.serviceName,
    required this.timeSlot,
    required this.priceAmount,
    required this.onDismiss,
    required this.onBackToHome,
  });

  final String serviceName;
  final String timeSlot;
  final String priceAmount;
  final VoidCallback onDismiss;
  final VoidCallback onBackToHome;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final message =
        'Your booking for $serviceName at $timeSlot is successful! '
        'Total amount to pay: $priceAmount.';

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.secondaryBackground,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.fromLTRB(
        AppMetrics.space20,
        AppMetrics.space12,
        AppMetrics.space20,
        AppMetrics.space24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag handle.
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: AppMetrics.space20),
              decoration: BoxDecoration(
                color: theme.alternate,
                borderRadius: BorderRadius.circular(AppMetrics.radiusChip),
              ),
            ),
          ),
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: theme.success.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.check_rounded, color: theme.success, size: 26),
          ),
          const SizedBox(height: AppMetrics.space16),
          Text('Booking confirmed', style: theme.headlineMedium),
          const SizedBox(height: AppMetrics.space8),
          Text(message, style: theme.bodyMedium),
          const SizedBox(height: AppMetrics.space24),
          FFButtonWidget(
            text: 'Back to Home',
            onPressed: onBackToHome,
            options: FFButtonOptions(
              width: double.infinity,
              color: theme.primary,
              textStyle: theme.titleMedium.copyWith(color: Colors.white),
              borderRadius: AppMetrics.radiusTile,
            ),
          ),
          const SizedBox(height: AppMetrics.space8),
          FFButtonWidget(
            text: 'Dismiss',
            onPressed: onDismiss,
            options: FFButtonOptions(
              width: double.infinity,
              color: theme.secondaryBackground,
              textStyle: theme.titleMedium.copyWith(color: theme.primary),
              borderSide: BorderSide(color: theme.alternate),
              borderRadius: AppMetrics.radiusTile,
            ),
          ),
        ],
      ),
    );
  }
}

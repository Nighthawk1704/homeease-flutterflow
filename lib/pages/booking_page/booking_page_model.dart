import 'package:flutter/material.dart';

import '../../custom_code/functions.dart';
import '../../flutter_flow/flutter_flow_model.dart';
import 'booking_page_widget.dart';

/// Model for [BookingPageWidget].
///
/// Computes the day's time slots once in [initState] so they aren't rebuilt on
/// every frame. The 10:00–17:00 window lives here as the page's configuration.
class BookingPageModel extends FlutterFlowModel<BookingPageWidget> {
  static const int openingHour = 10; // 10:00 AM
  static const int closingHour = 17; // 5:00 PM

  List<String> timeSlots = const [];

  @override
  void initState(BuildContext context) {
    timeSlots = generateTimeSlots(openingHour, closingHour);
  }

  @override
  void dispose() {}
}

/// Custom code functions, matching FlutterFlow's `custom_code/functions.dart`.

/// Formats a 24-hour hour as a 12-hour label on the hour, e.g. 13 -> "1:00 PM".
String _formatHour(int hour24) {
  final period = hour24 < 12 ? 'AM' : 'PM';
  final hour12 = hour24 % 12 == 0 ? 12 : hour24 % 12;
  return '$hour12:00 $period';
}

/// Builds the list of one-hour slot labels between [startHour] and [endHour]
/// (24-hour clock), e.g. `generateTimeSlots(10, 17)` yields
/// "10:00 AM - 11:00 AM" … "4:00 PM - 5:00 PM".
///
/// The opening and closing hours are parameters, so the schedule is
/// configuration rather than hardcoded markup.
List<String> generateTimeSlots(int startHour, int endHour) {
  if (endHour <= startHour) return const [];
  return [
    for (var hour = startHour; hour < endHour; hour++)
      '${_formatHour(hour)} - ${_formatHour(hour + 1)}',
  ];
}

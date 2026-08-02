import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// How a service is priced — per completed job, or per hour.
///
/// Kept as an enum rather than a free-text string so the unit can never be
/// misspelt and the price label is always rendered consistently.
enum PriceUnit { service, hour }

extension PriceUnitLabel on PriceUnit {
  /// Suffix shown after the price, e.g. `/ service` or `/ hour`.
  String get label {
    switch (this) {
      case PriceUnit.service:
        return 'service';
      case PriceUnit.hour:
        return 'hour';
    }
  }
}

/// A single home service offered in the catalog.
///
/// This is the app's `ServiceItem` custom data type. Price is stored as a plain
/// number plus a [PriceUnit]; the display string is derived, so the numeric and
/// human-readable forms can never drift apart.
@immutable
class ServiceItem {
  const ServiceItem({
    required this.name,
    required this.price,
    required this.unit,
    required this.icon,
  });

  final String name;
  final int price;
  final PriceUnit unit;
  final IconData icon;

  static final NumberFormat _inr = NumberFormat.currency(
    locale: 'en_IN',
    symbol: 'INR ',
    decimalDigits: 0,
  );

  /// Just the amount, e.g. `INR 100`.
  String get priceAmount => _inr.format(price).trim();

  /// The full catalog label, e.g. `INR 100 / service`.
  String get formattedPrice => '$priceAmount / ${unit.label}';

  @override
  bool operator ==(Object other) =>
      other is ServiceItem &&
      other.name == name &&
      other.price == price &&
      other.unit == unit &&
      other.icon == icon;

  @override
  int get hashCode => Object.hash(name, price, unit, icon);
}

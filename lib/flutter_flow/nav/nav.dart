import 'package:go_router/go_router.dart';

import '../../backend/schema/structs/service_item_struct.dart';
import '../../pages/booking_page/booking_page_widget.dart';
import '../../pages/service_catalog_page/service_catalog_page_widget.dart';

/// App router. Routes are named so navigation reads the FlutterFlow way —
/// `context.pushNamed('BookingPage', ...)` — and the booking route carries the
/// selected service as query parameters.
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'ServiceCatalogPage',
      builder: (context, state) => const ServiceCatalogPageWidget(),
    ),
    GoRoute(
      path: '/booking',
      name: 'BookingPage',
      builder: (context, state) {
        final q = state.uri.queryParameters;
        return BookingPageWidget(
          serviceName: q['serviceName'] ?? 'Service',
          servicePrice: int.tryParse(q['servicePrice'] ?? '') ?? 0,
          priceUnit: PriceUnit.values.firstWhere(
            (u) => u.name == q['priceUnit'],
            orElse: () => PriceUnit.service,
          ),
        );
      },
    ),
  ],
);

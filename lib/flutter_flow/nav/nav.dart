import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../pages/service_catalog_page/service_catalog_page_widget.dart';

/// App router. Routes are named so navigation reads the FlutterFlow way —
/// `context.pushNamed('BookingPage', ...)` — and the booking route will carry
/// the selected service as parameters in a later commit.
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'ServiceCatalogPage',
      builder: (context, state) => const ServiceCatalogPageWidget(),
    ),
  ],
);

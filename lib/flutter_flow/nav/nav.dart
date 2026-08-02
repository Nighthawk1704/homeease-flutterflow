import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// App router. Routes are named so navigation reads the FlutterFlow way —
/// `context.pushNamed('BookingPage', ...)` — and the booking route will carry
/// the selected service as parameters in a later commit.
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'ServiceCatalogPage',
      builder: (context, state) => const _ComingSoon(title: 'Service Catalog'),
    ),
  ],
);

/// Temporary placeholder shown until the real pages are wired in.
class _ComingSoon extends StatelessWidget {
  const _ComingSoon({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text(title)),
    );
  }
}

import 'package:flutter/material.dart';

void main() {
  runApp(const HomeEaseApp());
}

/// Root of the HomeEase prototype.
///
/// Kept intentionally thin — theming, state and routing are wired up in later
/// commits so each concern lands in the file that owns it.
class HomeEaseApp extends StatelessWidget {
  const HomeEaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'HomeEase',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(child: Text('HomeEase')),
      ),
    );
  }
}

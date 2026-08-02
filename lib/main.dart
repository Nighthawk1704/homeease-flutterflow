import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app_state.dart';
import 'flutter_flow/flutter_flow_theme.dart';
import 'flutter_flow/nav/nav.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const HomeEaseApp());
}

/// Root of the HomeEase prototype: app state, global theme and declarative
/// routing. The state provider lives here (not in `main`) so the whole app can
/// be pumped as a single widget in tests.
class HomeEaseApp extends StatelessWidget {
  const HomeEaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    return ChangeNotifierProvider(
      create: (_) => FFAppState(),
      child: MaterialApp.router(
        title: 'HomeEase',
        debugShowCheckedModeBanner: false,
        routerConfig: appRouter,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: theme.primaryBackground,
          colorScheme: ColorScheme.fromSeed(
            seedColor: theme.primary,
            primary: theme.primary,
          ),
        ),
      ),
    );
  }
}

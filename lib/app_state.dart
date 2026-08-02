import 'package:flutter/material.dart';

/// Global application state, following FlutterFlow's `FFAppState` convention.
///
/// Currently holds the service catalog (seeded in a later commit). Exposed to
/// the widget tree via `provider` so pages read it with
/// `context.watch<FFAppState>()`.
class FFAppState extends ChangeNotifier {
  FFAppState._internal();

  static final FFAppState _instance = FFAppState._internal();
  factory FFAppState() => _instance;
}

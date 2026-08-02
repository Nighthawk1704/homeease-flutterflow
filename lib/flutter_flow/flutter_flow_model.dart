import 'package:flutter/material.dart';

/// Lightweight re-implementation of FlutterFlow's page/component model
/// contract, so the hand-written code carries the same shape as an export.
///
/// Each page and component owns a `*Model` that holds its non-widget state and
/// child-component models, is created with [createModel] in `initState`, and is
/// disposed with the widget. Keeping this pattern means the code and the
/// FlutterFlow build guide describe the same structure.
abstract class FlutterFlowModel<W extends Widget> {
  bool _isInitialized = false;

  /// Called once, lazily, the first time the model is used from a widget.
  void initState(BuildContext context);

  void _init(BuildContext context) {
    if (!_isInitialized) {
      initState(context);
      _isInitialized = true;
    }
  }

  /// Release any resources (controllers, child models). Overridden as needed.
  void dispose();

  /// Disposes only if this model was actually initialised.
  void maybeDispose() {
    if (_isInitialized) {
      dispose();
    }
  }
}

/// Creates (or lazily initialises) a [FlutterFlowModel] for [context].
///
/// Mirrors `createModel(context, () => XModel())` from FlutterFlow exports.
T createModel<T extends FlutterFlowModel>(
  BuildContext context,
  T Function() defaultBuilder,
) {
  final model = defaultBuilder();
  model._init(context);
  return model;
}

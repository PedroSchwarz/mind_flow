import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:mindflow/app/design_system/app_theme.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Draws [widget] off screen, [width] logical pixels wide and as tall as it
/// needs, and returns it as a PNG. In the light theme: it's for paper.
///
/// Nothing is shown: the widget gets its own render tree, laid out and
/// painted once, never composited onto the screen.
Future<Uint8List> captureWidget(
  Widget widget, {
  required double width,
  required Locale locale,
  double pixelRatio = 3,
}) async {
  final boundary = RenderRepaintBoundary();
  final ui.FlutterView view =
      WidgetsBinding.instance.platformDispatcher.implicitView ??
      WidgetsBinding.instance.platformDispatcher.views.first;
  final renderView = RenderView(
    view: view,
    configuration: ViewConfiguration(
      logicalConstraints: BoxConstraints(maxWidth: width, maxHeight: 10000),
      devicePixelRatio: pixelRatio,
    ),
    // Loose: the boundary is only as tall as the widget.
    child: RenderPositionedBox(alignment: Alignment.topLeft, child: boundary),
  );
  final pipelineOwner = PipelineOwner()..rootNode = renderView;
  renderView.prepareInitialFrame();

  final buildOwner = BuildOwner(focusManager: FocusManager());
  final RenderObjectToWidgetElement<RenderBox> root =
      RenderObjectToWidgetAdapter(
        container: boundary,
        child: MediaQuery(
          data: MediaQueryData(devicePixelRatio: pixelRatio),
          // The generated delegates load synchronously: the first build has
          // the strings.
          child: Localizations(
            locale: locale,
            delegates: AppLocalizations.localizationsDelegates,
            child: Theme(
              data: AppTheme.light,
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: Material(
                  type: MaterialType.transparency,
                  child: SizedBox(width: width, child: widget),
                ),
              ),
            ),
          ),
        ),
      ).attachToRenderTree(buildOwner);

  try {
    buildOwner
      ..buildScope(root)
      ..finalizeTree();
    pipelineOwner
      ..flushLayout()
      ..flushCompositingBits()
      ..flushPaint();

    final ui.Image image = await boundary.toImage(pixelRatio: pixelRatio);
    try {
      final ByteData? bytes = await image.toByteData(
        format: ui.ImageByteFormat.png,
      );
      return bytes!.buffer.asUint8List();
    } finally {
      image.dispose();
    }
  } finally {
    // Unmounts the widget tree, so its states are disposed.
    RenderObjectToWidgetAdapter<RenderBox>(
      container: boundary,
    ).attachToRenderTree(buildOwner, root);
    buildOwner.finalizeTree();
  }
}

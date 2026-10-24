import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Window-size breakpoints and content widths. Layouts switch on the space
/// they're given, never on the kind of device: an iPad in split view gets
/// the phone layout, a wide desktop window the roomy one.
abstract final class AppLayout {
  /// From here the tabs move to a rail at the side.
  static const double medium = 600;

  /// From here the rail shows its labels.
  static const double large = 1200;

  /// From here pages with two kinds of content put them side by side.
  static const double twoColumns = 900;

  /// Forms and settings: a field much wider is hard to scan.
  static const double formWidth = 640;

  /// Running text: around 80 characters a line.
  static const double readingWidth = 760;

  /// Lists of conversations, lessons and steps.
  static const double contentWidth = 880;

  /// Two columns side by side.
  static const double wideWidth = 1240;

  /// The space on each side that centers content at most [maxWidth] wide
  /// in [available].
  static double inset(double available, double maxWidth) =>
      math.max(0, (available - maxWidth) / 2);
}

/// Centers a page's content at most [maxWidth] wide, while its scroll view
/// still spans the window: the scrollbar stays at the edge and a scroll
/// anywhere moves the page.
///
/// [builder] gets the horizontal insets to add to the content's padding.
class ContentWidth extends StatelessWidget {
  const ContentWidth({
    required this.builder,
    this.maxWidth = AppLayout.contentWidth,
    super.key,
  });

  final double maxWidth;
  final Widget Function(BuildContext context, EdgeInsets insets) builder;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => builder(
        context,
        EdgeInsets.symmetric(
          horizontal: AppLayout.inset(constraints.maxWidth, maxWidth),
        ),
      ),
    );
  }
}

/// [ContentWidth] for slivers: [slivers] are centered at most [maxWidth]
/// wide in the scroll view.
class SliverContentWidth extends StatelessWidget {
  const SliverContentWidth({
    required this.slivers,
    this.maxWidth = AppLayout.contentWidth,
    super.key,
  });

  final double maxWidth;
  final List<Widget> slivers;

  @override
  Widget build(BuildContext context) {
    return SliverLayoutBuilder(
      builder: (context, constraints) => SliverPadding(
        padding: EdgeInsets.symmetric(
          horizontal: AppLayout.inset(constraints.crossAxisExtent, maxWidth),
        ),
        sliver: SliverMainAxisGroup(slivers: slivers),
      ),
    );
  }
}

/// A fixed-size piece of a page (a form, a card, a message) at most
/// [maxWidth] wide, centered at the top of the space it's given.
class CenteredContent extends StatelessWidget {
  const CenteredContent({
    required this.child,
    this.maxWidth = AppLayout.contentWidth,
    this.alignment = Alignment.topCenter,
    super.key,
  });

  final double maxWidth;
  final AlignmentGeometry alignment;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}

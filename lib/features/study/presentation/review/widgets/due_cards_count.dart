import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/study/data/models/review_card.dart';
import 'package:mindflow/features/study/data/repositories/study_repository.dart';

/// Builds with how many review cards are due now, kept current as cards
/// change, as time passes and when the app comes back to the foreground.
///
/// For the Review tab's badge: it's light enough to live in the shell.
class DueCardsCount extends StatefulWidget {
  const DueCardsCount({required this.builder, super.key});

  final Widget Function(BuildContext context, int count) builder;

  @override
  State<DueCardsCount> createState() => _DueCardsCountState();
}

class _DueCardsCountState extends State<DueCardsCount> {
  late final StudyRepository _repository = locator<StudyRepository>();
  late final StreamSubscription<List<ReviewCard>> _subscription;
  late final Timer _timer;
  late final AppLifecycleListener _lifecycle;
  List<ReviewCard> _cards = const [];

  @override
  void initState() {
    super.initState();
    _subscription = _repository.watchCards().listen(
      (cards) => setState(() => _cards = cards),
    );
    // Cards come due on their own: recount every minute.
    _timer = Timer.periodic(const Duration(minutes: 1), (_) => _recount());
    _lifecycle = AppLifecycleListener(onResume: _recount);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _timer.cancel();
    unawaited(_subscription.cancel());
    super.dispose();
  }

  void _recount() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final DateTime now = _repository.now();
    final int count = _cards.where((card) => card.schedule.isDue(now)).length;
    return widget.builder(context, count);
  }
}

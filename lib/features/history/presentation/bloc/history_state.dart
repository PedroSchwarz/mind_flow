part of 'history_cubit.dart';

@freezed
abstract class HistoryState with _$HistoryState {
  const factory HistoryState({
    required User? user,
    UserInterest? selectedInterest,

    /// Every conversation for [selectedInterest] (all interests when it's
    /// `null`), most recently active first. `null` until the first rows are
    /// read from the database.
    List<ConversationSummary>? conversations,
  }) = _HistoryState;

  const HistoryState._();

  Set<UserInterest> get userInterests => user?.interests ?? const {};

  /// [conversations] split by the local day of their last activity, newest
  /// day first. Empty until they're loaded.
  List<HistoryDay> get days {
    final List<HistoryDay> days = [];
    for (final ConversationSummary summary in conversations ?? const []) {
      final DateTime at = summary.lastActivityAt.toLocal();
      final day = DateTime(at.year, at.month, at.day);
      // Sorted by activity, so a day's conversations are next to each other.
      if (days.lastOrNull?.day == day) {
        days.last.conversations.add(summary);
      } else {
        days.add((day: day, conversations: [summary]));
      }
    }
    return days;
  }
}

/// The conversations last active on `day` (local midnight).
typedef HistoryDay = ({DateTime day, List<ConversationSummary> conversations});

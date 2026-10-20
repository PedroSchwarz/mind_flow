import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mindflow/app/design_system/app_icons.dart';
import 'package:mindflow/features/study/presentation/review/widgets/due_cards_count.dart';
import 'package:mindflow/l10n/l10n.dart';

/// The bottom navigation around the tabs. Each tab keeps its own state and
/// scroll position while another one is shown.
///
/// Icons are outlined at rest and filled when selected; the Review tab
/// carries a badge with the cards due, so there's always a reason to open
/// it.
class AppShell extends StatelessWidget {
  const AppShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: DueCardsCount(
        builder: (context, dueCount) => NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: (index) => navigationShell.goBranch(
            index,
            // Tapping the current tab again goes back to its first page.
            initialLocation: index == navigationShell.currentIndex,
          ),
          destinations: [
            NavigationDestination(
              icon: const Icon(AppIcons.chatBubble),
              selectedIcon: const Icon(AppIcons.chatBubble, fill: 1),
              label: l10n.navHome,
            ),
            NavigationDestination(
              icon: const Icon(AppIcons.school),
              selectedIcon: const Icon(AppIcons.school, fill: 1),
              label: l10n.navLearn,
            ),
            NavigationDestination(
              icon: _DueBadge(
                count: dueCount,
                child: const Icon(AppIcons.style),
              ),
              selectedIcon: _DueBadge(
                count: dueCount,
                child: const Icon(AppIcons.style, fill: 1),
              ),
              label: l10n.navReview,
              tooltip: dueCount > 0
                  ? '${l10n.navReview}, ${l10n.reviewDueCount(dueCount)}'
                  : null,
            ),
            NavigationDestination(
              icon: const Icon(AppIcons.history),
              selectedIcon: const Icon(AppIcons.history, fill: 1),
              label: l10n.navHistory,
            ),
          ],
        ),
      ),
    );
  }
}

class _DueBadge extends StatelessWidget {
  const _DueBadge({required this.count, required this.child});

  final int count;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Badge(
      isLabelVisible: count > 0,
      label: Text(count > 99 ? '99+' : '$count'),
      child: child,
    );
  }
}

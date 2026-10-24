import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/study/presentation/review/widgets/due_cards_count.dart';
import 'package:mindflow/gen/assets.gen.dart';
import 'package:mindflow/l10n/l10n.dart';

/// The navigation around the tabs. Each tab keeps its own state and scroll
/// position while another one is shown.
///
/// A bottom bar on narrow windows; from [AppLayout.medium] a rail at the
/// side, which keeps the height for content, and from [AppLayout.large] a
/// rail with labels.
///
/// Icons are outlined at rest and filled when selected; the Review tab
/// carries a badge with the cards due, so there's always a reason to open
/// it.
class AppShell extends StatelessWidget {
  const AppShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  void _select(int index) => navigationShell.goBranch(
    index,
    // Tapping the current tab again goes back to its first page.
    initialLocation: index == navigationShell.currentIndex,
  );

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;

    return DueCardsCount(
      builder: (context, dueCount) {
        final List<_Tab> tabs = _Tab.all(context.l10n, dueCount);
        final bool hasRail = width >= AppLayout.medium;

        // One tree for both, with the tabs last in the row: resizing the
        // window across the breakpoint keeps their state.
        return Scaffold(
          body: Row(
            children: [
              if (hasRail) ...[
                _Rail(
                  tabs: tabs,
                  selectedIndex: navigationShell.currentIndex,
                  isExtended: width >= AppLayout.large,
                  onSelected: _select,
                ),
                VerticalDivider(width: 1, color: context.colors.borderSubtle),
              ],
              Expanded(child: navigationShell),
            ],
          ),
          bottomNavigationBar: hasRail
              ? null
              : NavigationBar(
                  selectedIndex: navigationShell.currentIndex,
                  onDestinationSelected: _select,
                  destinations: [
                    for (final _Tab tab in tabs)
                      NavigationDestination(
                        icon: tab.icon,
                        selectedIcon: tab.selectedIcon,
                        label: tab.label,
                        tooltip: tab.tooltip,
                      ),
                  ],
                ),
        );
      },
    );
  }
}

class _Rail extends StatelessWidget {
  const _Rail({
    required this.tabs,
    required this.selectedIndex,
    required this.isExtended,
    required this.onSelected,
  });

  final List<_Tab> tabs;
  final int selectedIndex;
  final bool isExtended;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return NavigationRail(
      selectedIndex: selectedIndex,
      onDestinationSelected: onSelected,
      extended: isExtended,
      minExtendedWidth: 232,
      labelType: isExtended ? .none : .all,
      groupAlignment: -1,
      leading: Padding(
        padding: const .only(top: AppSpacing.lg, bottom: AppSpacing.xxxl),
        child: _Brand(showName: isExtended),
      ),
      destinations: [
        for (final _Tab tab in tabs)
          NavigationRailDestination(
            icon: tab.icon,
            selectedIcon: tab.selectedIcon,
            label: Text(tab.label),
            padding: const .symmetric(vertical: AppSpacing.sm),
          ),
      ],
    );
  }
}

/// The app's icon, and its name when there's room.
class _Brand extends StatelessWidget {
  const _Brand({required this.showName});

  final bool showName;

  @override
  Widget build(BuildContext context) {
    final Widget icon = ClipRRect(
      borderRadius: const .all(.circular(AppSpacing.lg)),
      child: Image.asset(Assets.appicon.appicon.path, width: 40, height: 40),
    );
    if (!showName) return icon;

    return Padding(
      // Lines the icon up with the destinations' icons below.
      padding: const .only(left: AppSpacing.md),
      child: SizedBox(
        width: 200,
        child: Row(
          children: [
            icon,
            const Gap(AppSpacing.lg),
            Text(context.l10n.appTitle, style: context.textTheme.titleLarge),
          ],
        ),
      ),
    );
  }
}

/// One tab, for either the bar or the rail.
class _Tab {
  const _Tab({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    this.tooltip,
  });

  final Widget icon;
  final Widget selectedIcon;
  final String label;
  final String? tooltip;

  static List<_Tab> all(AppLocalizations l10n, int dueCount) => [
    _Tab(
      icon: const Icon(AppIcons.chatBubble),
      selectedIcon: const Icon(AppIcons.chatBubble, fill: 1),
      label: l10n.navHome,
    ),
    _Tab(
      icon: const Icon(AppIcons.school),
      selectedIcon: const Icon(AppIcons.school, fill: 1),
      label: l10n.navLearn,
    ),
    _Tab(
      icon: _DueBadge(count: dueCount, child: const Icon(AppIcons.style)),
      selectedIcon: _DueBadge(
        count: dueCount,
        child: const Icon(AppIcons.style, fill: 1),
      ),
      label: l10n.navReview,
      tooltip: dueCount > 0
          ? '${l10n.navReview}, ${l10n.reviewDueCount(dueCount)}'
          : null,
    ),
    _Tab(
      icon: const Icon(AppIcons.history),
      selectedIcon: const Icon(AppIcons.history, fill: 1),
      label: l10n.navHistory,
    ),
  ];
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

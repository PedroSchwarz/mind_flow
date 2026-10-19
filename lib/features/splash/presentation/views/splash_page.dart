import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/home/presentation/views/home_page.dart';
import 'package:mindflow/features/onboarding/presentation/views/onboarding_page.dart';
import 'package:mindflow/features/splash/presentation/bloc/splash_cubit.dart';
import 'package:mindflow/features/study/presentation/review/views/review_page.dart';
import 'package:mindflow/gen/assets.gen.dart';
import 'package:mindflow/l10n/l10n.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  static const String routeName = 'splash';

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  /// Shorter than [SplashCubit.defaultMinimumDuration], so the intro has
  /// settled before the cubit navigates.
  static const Duration _introDuration = Duration(milliseconds: 1400);
  static const double _logoSize = 140;

  late final SplashCubit _cubit;

  // One controller, staggered with intervals: the glow opens, the logo
  // settles into it, then the name follows.
  late final AnimationController _controller = .new(
    vsync: this,
    duration: _introDuration,
  );
  late final Animation<double> _glow = _interval(0, 0.8);
  late final Animation<double> _logo = _interval(0.1, 0.65);
  late final Animation<double> _title = _interval(0.45, 1);
  bool _started = false;

  Animation<double> _interval(double begin, double end) => CurvedAnimation(
    parent: _controller,
    curve: Interval(begin, end, curve: Curves.easeOutCubic),
  );

  @override
  void initState() {
    super.initState();
    _cubit = locator<SplashCubit>();
    unawaited(_cubit.load());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    // Reduced motion: show the finished splash without animating.
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else {
      unawaited(_controller.forward());
    }
  }

  @override
  void dispose() {
    unawaited(_cubit.close());
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color glow = context.colors.interactivePrimary;

    return BlocListener<SplashCubit, SplashState>(
      bloc: _cubit,
      listenWhen: (previous, current) =>
          previous.navigation != current.navigation,
      listener: (context, state) {
        if (state.navigation case final SplashNavigation navigation?) {
          context.goNamed(switch (navigation) {
            .home => HomePage.routeName,
            .onboarding => OnboardingPage.routeName,
            .review => ReviewPage.routeName,
          });
        }
      },
      child: Scaffold(
        body: Stack(
          fit: .expand,
          children: [
            // A radial gradient gives the soft glow for a fraction of the
            // cost of blurring a full-screen layer every frame.
            RepaintBoundary(
              child: Center(
                child: FadeTransition(
                  opacity: _glow,
                  child: ScaleTransition(
                    scale: Tween<double>(begin: 0.6, end: 1).animate(_glow),
                    child: SizedBox.square(
                      dimension: _logoSize * 3,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          shape: .circle,
                          gradient: RadialGradient(
                            colors: [
                              glow.withValues(alpha: 0.35),
                              glow.withValues(alpha: 0),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Center(
              child: Column(
                mainAxisSize: .min,
                children: [
                  FadeTransition(
                    opacity: _logo,
                    child: ScaleTransition(
                      scale: Tween<double>(begin: 0.88, end: 1).animate(_logo),
                      child: Image.asset(
                        Assets.appicon.appicon.path,
                        width: _logoSize,
                        height: _logoSize,
                        // The name below says the same thing.
                        excludeFromSemantics: true,
                      ),
                    ),
                  ),
                  const Gap(AppSpacing.xl),
                  FadeTransition(
                    opacity: _title,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.4),
                        end: Offset.zero,
                      ).animate(_title),
                      child: Text(
                        context.l10n.appTitle,
                        style: context.textTheme.headlineSmall,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

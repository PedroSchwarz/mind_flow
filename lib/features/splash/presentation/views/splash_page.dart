import 'dart:async';

import 'package:ai_app/app/locator/locator.dart';
import 'package:ai_app/features/home/presentation/views/home_page.dart';
import 'package:ai_app/features/onboarding/presentation/views/onboarding_page.dart';
import 'package:ai_app/features/splash/presentation/bloc/splash_cubit.dart';
import 'package:ai_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  static const String routeName = 'splash';

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  late final SplashCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = locator.get<SplashCubit>();
    unawaited(_cubit.load());
  }

  @override
  void dispose() {
    unawaited(_cubit.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashCubit, SplashState>(
      bloc: _cubit,
      listenWhen: (previous, current) =>
          previous.navigation != current.navigation,
      listener: (context, state) {
        if (state.navigation case final SplashNavigation navigation?) {
          context.replaceNamed(switch (navigation) {
            .home => HomePage.routeName,
            .onboarding => OnboardingPage.routeName,
          });
        }
      },
      child: Scaffold(body: Center(child: Text(context.l10n.splashLoading))),
    );
  }
}

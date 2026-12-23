import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/app_primary_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/bloc/app_bloc.dart';
import 'package:sartoria/src/feature/app/presentation/pages/main_page.dart';
import 'package:sartoria/src/feature/app/presentation/pages/splash_page.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';

@RoutePage(name: 'LauncherRoute')
class LauncherPage extends StatefulWidget {
  const LauncherPage({super.key});

  @override
  State<LauncherPage> createState() => _LauncherPageState();
}

class _LauncherPageState extends State<LauncherPage> {
  bool _isSplashFinished = false;

  @override
  void initState() {
    super.initState();
    context.read<AppBloc>().add(const AppEvent.started());
  }

  void _onSplashCompleted() {
    if (!mounted || _isSplashFinished) return;
    setState(() => _isSplashFinished = true);
  }

  void _resetToLauncherIfNeeded() {
    final rootRouter = context.router.root;
    if (rootRouter.current.name != LauncherRoute.name) {
      rootRouter.replaceAll([const LauncherRoute()]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppBloc, AppState>(
      listener: (context, state) {
        if (state is AppUnauthenticated) {
          _resetToLauncherIfNeeded();
        }
      },
      builder: (context, state) {
        final Widget child;
        if (!_isSplashFinished || state is AppLoading) {
          child = SplashPage(key: const ValueKey('splash'), onCompleted: _onSplashCompleted);
        } else {
          child = switch (state) {
            AppAuthenticated() => const MainPage(key: ValueKey('main')),
            AppUnauthenticated() => const MainPage(key: ValueKey('main')),
            AppFailure(:final message) => _LauncherFailure(
              key: const ValueKey('failure'),
              message: message,
            ),
            AppLoading() => SplashPage(
              key: const ValueKey('splash'),
              onCompleted: _onSplashCompleted,
            ),
          };
        }

        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 450),
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeIn,
          child: child,
        );
      },
    );
  }
}

class _LauncherFailure extends StatelessWidget {
  const _LauncherFailure({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.homeBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                message,
                textAlign: TextAlign.center,
                style: AppTextStyles.body16Regular.copyWith(color: AppColors.homeTextPrimary),
              ),
              const SizedBox(height: AppGaps.lg),
              AppPrimaryButton(
                label: context.localized.commonRetry,
                onPressed: () => context.read<AppBloc>().add(const AppEvent.started()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

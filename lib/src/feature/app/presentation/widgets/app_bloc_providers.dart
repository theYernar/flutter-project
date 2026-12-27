import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/bloc/app_bloc.dart';
import 'package:sartoria/src/feature/app/bloc/locale_cubit.dart';

/// A wrapper widget that provides all global BLoCs/Cubits to the application.
/// Add new global providers here to keep [App] widget clean.
class AppBlocProviders extends StatelessWidget {
  const AppBlocProviders({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AppBloc(
            authRepository: context.repository.authRepository,
            cartRepository: context.repository.cartRepository,
            favoriteRepository: context.repository.favoriteRepository,
          ),
        ),
        BlocProvider(create: (_) => LocaleCubit()),
      ],
      child: child,
    );
  }
}

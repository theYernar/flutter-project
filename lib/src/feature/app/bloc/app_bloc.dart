import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:sartoria/src/core/utils/talker_logger_util.dart';
import 'package:sartoria/src/feature/auth/data/auth_repository.dart';
import 'package:sartoria/src/feature/cart/data/cart_repository.dart';
import 'package:sartoria/src/feature/favorite/data/favorite_repository.dart';

final class AppBloc extends Bloc<AppEvent, AppState> {
  AppBloc({required this._authRepository, this._cartRepository, this._favoriteRepository})
    : super(const AppState.loading()) {
    _sessionExpiredSubscription = _authRepository.sessionExpired.listen((_) {
      add(const AppEvent.sessionExpired());
    });

    on<AppStarted>(_onStarted);
    on<AppSignedIn>(_onSignedIn);
    on<AppLoggedOut>(_onLoggedOut);
    on<AppSessionExpired>(_onSessionExpired);
  }

  final IAuthRepository _authRepository;
  final ICartRepository? _cartRepository;
  final IFavoriteRepository? _favoriteRepository;
  late final StreamSubscription<void> _sessionExpiredSubscription;

  Future<void> _onStarted(AppStarted event, Emitter<AppState> emit) async {
    try {
      _emitLoadingIfNeeded(emit);
      try {
        await _authRepository.getSettings();
      } on Object catch (error, st) {
        TalkerLoggerUtil.talker.warning('Failed to load app settings: $error', error, st);
      }
      emit(
        _authRepository.isAuthenticated
            ? const AppState.authenticated()
            : const AppState.unauthenticated(),
      );
    } catch (error, st) {
      TalkerLoggerUtil.talker.error('AppBloc started error: $error', error, st);
      emit(AppState.failure(message: error.toString()));
    }
  }

  Future<void> _onSignedIn(AppSignedIn event, Emitter<AppState> emit) async {
    await _syncGuestListsIfNeeded();
    await _syncPushTokenSafely();
    emit(const AppState.authenticated());
  }

  Future<void> _syncPushTokenSafely() async {
    try {
      await _authRepository.syncPushToken();
    } on Object catch (error, st) {
      TalkerLoggerUtil.talker.warning('Failed to sync push token: $error', error, st);
    }
  }

  Future<void> _syncGuestListsIfNeeded() async {
    final cart = _cartRepository?.guestCartPayload ?? const <Map<String, dynamic>>[];
    final favorites = _favoriteRepository?.guestFavoriteSlugs ?? const <String>[];
    final looks = _favoriteRepository?.guestLookSlugs ?? const <String>[];
    if (cart.isEmpty && favorites.isEmpty && looks.isEmpty) return;

    try {
      await _authRepository.syncGuestLists(cart: cart, favorites: favorites, looks: looks);
      await _cartRepository?.clearGuestCart();
      await _favoriteRepository?.clearGuestLists();
    } on Object catch (error, st) {
      TalkerLoggerUtil.talker.warning('Failed to sync guest lists: $error', error, st);
    }
  }

  Future<void> _onLoggedOut(AppLoggedOut event, Emitter<AppState> emit) async {
    await _clearSession(emit, revokeOnServer: true);
  }

  Future<void> _onSessionExpired(AppSessionExpired event, Emitter<AppState> emit) async {
    await _clearSession(emit, revokeOnServer: false);
  }

  Future<void> _clearSession(Emitter<AppState> emit, {required bool revokeOnServer}) async {
    try {
      _emitLoadingIfNeeded(emit);
      await _authRepository.logout(revokeOnServer: revokeOnServer);
      emit(const AppState.unauthenticated());
    } catch (error, st) {
      TalkerLoggerUtil.talker.error('AppBloc logout error: $error', error, st);
      emit(AppState.failure(message: error.toString()));
    }
  }

  void _emitLoadingIfNeeded(Emitter<AppState> emit) {
    if (state is! AppLoading) {
      emit(const AppState.loading());
    }
  }

  @override
  Future<void> close() async {
    await _sessionExpiredSubscription.cancel();
    return super.close();
  }
}

sealed class AppEvent extends Equatable {
  const AppEvent();

  const factory AppEvent.started() = AppStarted;

  const factory AppEvent.signedIn() = AppSignedIn;

  const factory AppEvent.loggedOut() = AppLoggedOut;

  const factory AppEvent.sessionExpired() = AppSessionExpired;

  @override
  List<Object?> get props => [];
}

final class AppStarted extends AppEvent {
  const AppStarted();
}

final class AppSignedIn extends AppEvent {
  const AppSignedIn();
}

final class AppLoggedOut extends AppEvent {
  const AppLoggedOut();
}

final class AppSessionExpired extends AppEvent {
  const AppSessionExpired();
}

sealed class AppState extends Equatable {
  const AppState();

  const factory AppState.loading() = AppLoading;

  const factory AppState.authenticated() = AppAuthenticated;

  const factory AppState.unauthenticated() = AppUnauthenticated;

  const factory AppState.failure({required String message}) = AppFailure;

  @override
  List<Object?> get props => [];
}

final class AppLoading extends AppState {
  const AppLoading();
}

final class AppAuthenticated extends AppState {
  const AppAuthenticated();
}

final class AppUnauthenticated extends AppState {
  const AppUnauthenticated();
}

final class AppFailure extends AppState {
  const AppFailure({required this.message});

  final String message;

  @override
  List<Object?> get props => [message];
}

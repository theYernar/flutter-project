import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/profile/data/profile_repository.dart';

part 'club_bonus_history_cubit.freezed.dart';

class ClubBonusHistoryCubit extends Cubit<ClubBonusHistoryState> {
  ClubBonusHistoryCubit({this._repository, List<Map<String, dynamic>>? initialTransactions})
    : super(
        ClubBonusHistoryState(
          transactions: initialTransactions ?? const [],
          hasLoaded: initialTransactions != null,
        ),
      );

  final IProfileRepository? _repository;

  Future<void> loadHistory() async {
    final repo = _repository;
    if (repo == null || state.isLoading) return;
    emit(state.copyWith(isLoading: true, failureMessage: null));

    try {
      final transactions = await repo.getClubHistory();
      if (isClosed) return;
      emit(state.copyWith(transactions: transactions, isLoading: false, hasLoaded: true));
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, failureMessage: errorMessageOf(error)));
    }
  }
}

@freezed
sealed class ClubBonusHistoryState with _$ClubBonusHistoryState {
  const factory ClubBonusHistoryState({
    @Default([]) List<Map<String, dynamic>> transactions,
    @Default(false) bool isLoading,
    @Default(false) bool hasLoaded,
    String? failureMessage,
  }) = _ClubBonusHistoryState;
}

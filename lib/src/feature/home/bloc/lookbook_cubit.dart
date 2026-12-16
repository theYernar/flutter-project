import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/home/data/home_repository.dart';

part 'lookbook_cubit.freezed.dart';

class LookbookCubit extends Cubit<LookbookState> {
  LookbookCubit({required this._repository}) : super(const LookbookState());

  final IHomeRepository _repository;

  Future<void> loadLookbook({String? tab}) async {
    final targetTab = tab ?? state.selectedTab;
    emit(state.copyWith(selectedTab: targetTab, isLoading: true, failureMessage: null));

    try {
      final data = await _repository.getLookbookData(tab: targetTab);
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, data: data));
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, failureMessage: errorMessageOf(error)));
    }
  }

  Future<void> selectTab(String tab) async {
    if (tab == state.selectedTab) return;
    await loadLookbook(tab: tab);
  }
}

@freezed
sealed class LookbookState with _$LookbookState {
  const factory LookbookState({
    @Default('all') String selectedTab,
    Map<String, dynamic>? data,
    @Default(false) bool isLoading,
    String? failureMessage,
  }) = _LookbookState;
}

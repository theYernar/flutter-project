import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/profile/data/profile_repository.dart';

part 'profile_orders_cubit.freezed.dart';

enum ProfileOrdersTab { active, completed }

class ProfileOrdersCubit extends Cubit<ProfileOrdersState> {
  ProfileOrdersCubit({required this._repository, List<Map<String, dynamic>>? initialOrders})
    : super(
        ProfileOrdersState(
          activeOrders: initialOrders == null
              ? const []
              : initialOrders
                    .where((order) => !ProfileOrdersStateX.isCompletedOrder(order))
                    .toList(),
          completedOrders: initialOrders == null
              ? const []
              : initialOrders.where(ProfileOrdersStateX.isCompletedOrder).toList(),
          hasLoaded: initialOrders != null,
        ),
      );

  final IProfileRepository _repository;

  Future<void> loadOrders() async {
    if (state.isLoading) return;
    emit(state.copyWith(isLoading: true, failureMessage: null));

    try {
      final results = await Future.wait([
        _repository.getOrders(state: 'active'),
        _repository.getOrders(state: 'finished'),
      ]);
      if (isClosed) return;
      emit(
        state.copyWith(
          activeOrders: results[0],
          completedOrders: results[1],
          isLoading: false,
          hasLoaded: true,
        ),
      );
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, failureMessage: errorMessageOf(error)));
    }
  }

  void selectTab(ProfileOrdersTab tab) {
    if (state.selectedTab == tab) return;
    emit(state.copyWith(selectedTab: tab));
  }
}

@freezed
sealed class ProfileOrdersState with _$ProfileOrdersState {
  const factory ProfileOrdersState({
    @Default(ProfileOrdersTab.active) ProfileOrdersTab selectedTab,
    @Default([]) List<Map<String, dynamic>> activeOrders,
    @Default([]) List<Map<String, dynamic>> completedOrders,
    @Default(false) bool isLoading,
    @Default(false) bool hasLoaded,
    String? failureMessage,
  }) = _ProfileOrdersState;
}

extension ProfileOrdersStateX on ProfileOrdersState {
  static bool isCompletedOrder(Map<String, dynamic> order) {
    final status = '${order['status'] ?? ''}';
    return status == 'delivered' || status == 'completed' || status == 'cancelled';
  }

  List<Map<String, dynamic>> get visibleOrders => switch (selectedTab) {
    ProfileOrdersTab.active => activeOrders,
    ProfileOrdersTab.completed => completedOrders,
  };
}

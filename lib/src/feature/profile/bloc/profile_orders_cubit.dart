import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/profile/data/profile_repository.dart';

part 'profile_orders_cubit.freezed.dart';

enum ProfileOrdersTab { active, completed }

class ProfileOrdersCubit extends Cubit<ProfileOrdersState> {
  ProfileOrdersCubit({required this._repository, List<Map<String, dynamic>>? initialOrders})
    : super(
        ProfileOrdersState(orders: initialOrders ?? const [], hasLoaded: initialOrders != null),
      );

  final IProfileRepository _repository;

  Future<void> loadOrders() async {
    if (state.isLoading) return;
    emit(state.copyWith(isLoading: true, failureMessage: null));

    try {
      final data = await _repository.getProfileData();
      if (isClosed) return;
      final orders = (data['orders'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .toList();
      emit(state.copyWith(orders: orders, isLoading: false, hasLoaded: true));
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
    @Default([]) List<Map<String, dynamic>> orders,
    @Default(false) bool isLoading,
    @Default(false) bool hasLoaded,
    String? failureMessage,
  }) = _ProfileOrdersState;
}

extension ProfileOrdersStateX on ProfileOrdersState {
  static bool isCompletedOrder(Map<String, dynamic> order) {
    final status = '${order['status'] ?? ''}';
    return status == 'delivered' || status == 'cancelled';
  }

  List<Map<String, dynamic>> get activeOrders =>
      orders.where((order) => !isCompletedOrder(order)).toList();

  List<Map<String, dynamic>> get completedOrders => orders.where(isCompletedOrder).toList();

  List<Map<String, dynamic>> get visibleOrders => switch (selectedTab) {
    ProfileOrdersTab.active => activeOrders,
    ProfileOrdersTab.completed => completedOrders,
  };
}

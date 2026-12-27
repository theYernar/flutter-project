import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/profile/data/profile_repository.dart';

part 'profile_addresses_cubit.freezed.dart';

class ProfileAddressesCubit extends Cubit<ProfileAddressesState> {
  ProfileAddressesCubit({
    IProfileRepository? repository,
    List<Map<String, dynamic>> initialAddresses = const [],
  }) : _repository = repository,
       super(
         ProfileAddressesState(
           addresses: initialAddresses,
           hasLoaded: repository == null || initialAddresses.isNotEmpty,
         ),
       );

  final IProfileRepository? _repository;

  Future<void> loadAddresses() async {
    final repo = _repository;
    if (repo == null || state.isLoading) return;
    emit(state.copyWith(isLoading: true, failureMessage: null));

    try {
      final addresses = await repo.getAddresses();
      if (isClosed) return;
      emit(state.copyWith(addresses: addresses, isLoading: false, hasLoaded: true));
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, failureMessage: errorMessageOf(error)));
    }
  }

  void addAddress(Map<String, dynamic> address) {
    emit(state.copyWith(addresses: [...state.addresses, address]));
  }

  Future<void> createAddress(Map<String, dynamic> addressData) async {
    final repo = _repository;
    if (repo == null) {
      addAddress(addressData);
      return;
    }

    final label = '${addressData['label'] ?? 'Дом'}'.trim();
    final formatted = '${addressData['formatted'] ?? addressData['street'] ?? ''}'.trim();
    if (formatted.isEmpty) return;

    emit(state.copyWith(isMutating: true, failureMessage: null));
    try {
      final created = await repo.addAddress(
        label: label.isEmpty ? 'Дом' : label,
        address: formatted,
      );
      if (isClosed) return;
      emit(state.copyWith(addresses: [...state.addresses, created], isMutating: false));
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isMutating: false, failureMessage: errorMessageOf(error)));
    }
  }

  void removeAddress(String id) {
    final next = state.addresses.where((item) => '${item['id'] ?? ''}' != id).toList();
    emit(state.copyWith(addresses: next));
  }

  Future<void> deleteAddress(String id) async {
    final repo = _repository;
    final numericId = int.tryParse(id);
    if (repo == null || numericId == null) {
      removeAddress(id);
      return;
    }

    emit(state.copyWith(isMutating: true, failureMessage: null));
    try {
      await repo.deleteAddress(numericId);
      if (isClosed) return;
      removeAddress(id);
      emit(state.copyWith(isMutating: false));
    } on Object catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isMutating: false, failureMessage: errorMessageOf(error)));
    }
  }
}

@freezed
sealed class ProfileAddressesState with _$ProfileAddressesState {
  const factory ProfileAddressesState({
    @Default([]) List<Map<String, dynamic>> addresses,
    @Default(false) bool isLoading,
    @Default(false) bool hasLoaded,
    @Default(false) bool isMutating,
    String? failureMessage,
  }) = _ProfileAddressesState;
}

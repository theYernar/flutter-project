import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_addresses_cubit.freezed.dart';

class ProfileAddressesCubit extends Cubit<ProfileAddressesState> {
  ProfileAddressesCubit({List<Map<String, dynamic>> initialAddresses = const []})
    : super(ProfileAddressesState(addresses: initialAddresses));

  void addAddress(Map<String, dynamic> address) {
    emit(state.copyWith(addresses: [...state.addresses, address]));
  }

  void removeAddress(String id) {
    final next = state.addresses.where((item) => '${item['id'] ?? ''}' != id).toList();
    emit(state.copyWith(addresses: next));
  }
}

@freezed
sealed class ProfileAddressesState with _$ProfileAddressesState {
  const factory ProfileAddressesState({@Default([]) List<Map<String, dynamic>> addresses}) =
      _ProfileAddressesState;
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/catalog/data/catalog_repository.dart';

part 'catalog_cubit.freezed.dart';

class CatalogCubit extends Cubit<CatalogState> {
  CatalogCubit({required this._repository}) : super(const CatalogState.initial());

  final ICatalogRepository _repository;

  Future<void> loadCatalog({String? section}) async {
    final targetSection = section ?? state.selectedSection;
    if (state is _Loading && state.selectedSection == targetSection) return;
    final previousData = state.data;

    emit(CatalogState.loading(selectedSection: targetSection, data: previousData));

    try {
      final result = await _repository.getCatalogData(section: targetSection);
      if (isClosed) return;
      emit(CatalogState.success(selectedSection: targetSection, data: result));
    } on Object catch (error) {
      if (isClosed) return;
      emit(
        CatalogState.failure(
          message: errorMessageOf(error),
          selectedSection: targetSection,
          data: previousData,
        ),
      );
    }
  }

  Future<void> selectSection(String sectionId) async {
    if (sectionId == state.selectedSection && state is _Success) return;
    await loadCatalog(section: sectionId);
  }
}

@freezed
sealed class CatalogState with _$CatalogState {
  const CatalogState._();

  const factory CatalogState.initial({
    @Default('women') String selectedSection,
    Map<String, dynamic>? data,
  }) = _Initial;

  const factory CatalogState.loading({
    @Default('women') String selectedSection,
    Map<String, dynamic>? data,
  }) = _Loading;

  const factory CatalogState.success({
    required String selectedSection,
    required Map<String, dynamic> data,
  }) = _Success;

  const factory CatalogState.failure({
    required String message,
    @Default('women') String selectedSection,
    Map<String, dynamic>? data,
  }) = _Failure;
}

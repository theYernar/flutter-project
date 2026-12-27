import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sartoria/src/core/utils/error_message_util.dart';
import 'package:sartoria/src/feature/profile/data/profile_repository.dart';

part 'order_review_cubit.freezed.dart';

enum OrderReviewFit { runsSmall, trueToSize, runsLarge }

class OrderReviewCubit extends Cubit<OrderReviewState> {
  OrderReviewCubit({this._repository}) : super(const OrderReviewState());

  final IProfileRepository? _repository;

  void setRating(int rating) {
    final clamped = rating.clamp(1, 5);
    if (state.rating == clamped) return;
    emit(state.copyWith(rating: clamped, errorMessage: null));
  }

  void selectFit(OrderReviewFit fit) {
    emit(state.copyWith(fit: state.fit == fit ? null : fit, errorMessage: null));
  }

  void onCommentChanged(String comment) {
    emit(state.copyWith(comment: comment, errorMessage: null));
  }

  Future<bool> submitReview({
    required String orderReference,
    required int? itemId,
    String? photoPath,
  }) async {
    if (state.isSubmitting || state.rating <= 0) return false;
    final repo = _repository;
    if (repo == null || orderReference.isEmpty || itemId == null) return true;

    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    try {
      await repo.submitReview(
        orderReference: orderReference,
        itemId: itemId,
        rating: state.rating,
        fit: switch (state.fit) {
          OrderReviewFit.runsSmall => 'small',
          OrderReviewFit.trueToSize => 'true',
          OrderReviewFit.runsLarge => 'large',
          null => null,
        },
        body: state.comment.trim().isEmpty ? null : state.comment.trim(),
        photoPath: photoPath,
      );
      if (isClosed) return false;
      emit(state.copyWith(isSubmitting: false));
      return true;
    } on Object catch (error) {
      if (isClosed) return false;
      final fields = fieldErrorsOf(error);
      emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage:
              fields['media'] ?? fields['rating'] ?? fields['body'] ?? errorMessageOf(error),
        ),
      );
      return false;
    }
  }
}

@freezed
sealed class OrderReviewState with _$OrderReviewState {
  const factory OrderReviewState({
    @Default(0) int rating,
    OrderReviewFit? fit,
    @Default('') String comment,
    @Default(false) bool isSubmitting,
    String? errorMessage,
  }) = _OrderReviewState;
}

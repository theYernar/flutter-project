import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_review_cubit.freezed.dart';

enum OrderReviewFit { runsSmall, trueToSize, runsLarge }

class OrderReviewCubit extends Cubit<OrderReviewState> {
  OrderReviewCubit() : super(const OrderReviewState());

  void setRating(int rating) {
    final clamped = rating.clamp(1, 5);
    if (state.rating == clamped) return;
    emit(state.copyWith(rating: clamped));
  }

  void selectFit(OrderReviewFit fit) {
    emit(state.copyWith(fit: state.fit == fit ? null : fit));
  }

  void onCommentChanged(String comment) {
    emit(state.copyWith(comment: comment));
  }
}

@freezed
sealed class OrderReviewState with _$OrderReviewState {
  const factory OrderReviewState({
    @Default(0) int rating,
    OrderReviewFit? fit,
    @Default('') String comment,
  }) = _OrderReviewState;
}

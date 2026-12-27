import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/presentation/widgets/media/app_media_image.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';
import 'package:sartoria/src/feature/app/router/app_router.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/auth_field_error.dart';
import 'package:sartoria/src/feature/profile/bloc/order_review_cubit.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/order_review_comment_field.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/order_review_fit_selector.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/order_review_star_bar.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_sticky_pill_button.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_subpage_header.dart';

@RoutePage()
class OrderReviewPage extends StatelessWidget {
  const OrderReviewPage({required this.order, super.key});

  final Map<String, dynamic> order;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OrderReviewCubit(repository: context.repository.profileRepository),
      child: _OrderReviewContent(order: order),
    );
  }
}

class _OrderReviewContent extends StatefulWidget {
  const _OrderReviewContent({required this.order});

  final Map<String, dynamic> order;

  @override
  State<_OrderReviewContent> createState() => _OrderReviewContentState();
}

class _OrderReviewContentState extends State<_OrderReviewContent> {
  final TextEditingController _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Map<String, dynamic> _primaryItem() {
    final items = (widget.order['items'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    if (items.isNotEmpty) return items.first;
    return widget.order;
  }

  Future<void> _onSubmit() async {
    final item = _primaryItem();
    final reference = '${widget.order['reference'] ?? widget.order['order_number'] ?? ''}';
    final rawId = item['numeric_id'] ?? int.tryParse('${item['id'] ?? ''}');
    final itemId = rawId is int ? rawId : int.tryParse('$rawId');

    context.focusScope.unfocus();
    final ok = await context.read<OrderReviewCubit>().submitReview(
      orderReference: reference,
      itemId: itemId,
    );
    if (!ok || !mounted) return;
    context.router.push(const OrderReviewSuccessRoute());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localized;
    final item = _primaryItem();
    final imageUrl = '${item['image_url'] ?? widget.order['image_url'] ?? ''}';
    final title = '${item['title'] ?? ''}';
    final size = '${item['size'] ?? ''}';
    final color = '${item['color'] ?? ''}';
    final variantParts = [if (size.isNotEmpty) size, if (color.isNotEmpty) color];

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.homeBg,
        body: SafeArea(
          bottom: false,
          child: BlocBuilder<OrderReviewCubit, OrderReviewState>(
            builder: (context, state) {
              final cubit = context.read<OrderReviewCubit>();

              return Column(
                children: [
                  ProfileSubpageHeader(
                    title: l10n.reviewHeaderTitle,
                    onBackTap: () => context.router.maybePop(),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(
                        AppSizes.pagePadding,
                        12,
                        AppSizes.pagePadding,
                        24,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              AppMediaImage(
                                imageUrl: imageUrl,
                                width: 72,
                                height: 94,
                                borderRadius: BorderRadius.circular(14),
                                alignment: Alignment.topCenter,
                              ),
                              const Gap(14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTextStyles.fs16w400.copyWith(
                                        color: AppColors.black,
                                      ),
                                    ),
                                    if (variantParts.isNotEmpty) ...[
                                      const Gap(4),
                                      Text(
                                        variantParts.join(' · '),
                                        style: AppTextStyles.fs14w400.copyWith(
                                          color: AppColors.homeTextSecondary,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const Gap(AppGaps.lg),
                          const Divider(height: 1, thickness: 1, color: AppColors.profileDivider),
                          const Gap(AppGaps.xl),
                          Center(
                            child: Text(
                              l10n.reviewQuestionTitle,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: AppColors.black,
                                fontSize: 28,
                                fontWeight: FontWeight.w400,
                                height: 1.2,
                              ),
                            ),
                          ),
                          const Gap(14),
                          OrderReviewStarBar(
                            rating: state.rating,
                            onRatingSelected: cubit.setRating,
                          ),
                          const Gap(28),
                          OrderReviewFitSelector(
                            selectedFit: state.fit,
                            onFitSelected: cubit.selectFit,
                          ),
                          const Gap(AppGaps.lg),
                          OrderReviewCommentField(
                            label: l10n.reviewCommentLabel,
                            hintText: l10n.reviewCommentHint,
                            controller: _commentController,
                            onChanged: cubit.onCommentChanged,
                          ),
                          const Gap(AppGaps.lg),
                          BouncyButton(
                            onTap: () => HapticFeedback.selectionClick(),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.photo_camera_outlined,
                                    size: 22,
                                    color: AppColors.black,
                                  ),
                                  const Gap(10),
                                  Text(
                                    l10n.reviewAddPhoto,
                                    style: AppTextStyles.fs15w400.copyWith(color: AppColors.black),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (state.errorMessage != null) ...[
                            const Gap(AppGaps.md),
                            AuthFieldError(message: state.errorMessage!),
                          ],
                        ],
                      ),
                    ),
                  ),
                  ProfileStickyPillButton(
                    label: l10n.reviewSubmitButton,
                    isEnabled: state.rating > 0,
                    isLoading: state.isSubmitting,
                    onTap: _onSubmit,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

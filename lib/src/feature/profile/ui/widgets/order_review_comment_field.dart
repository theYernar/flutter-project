import 'package:flutter/material.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class OrderReviewCommentField extends StatefulWidget {
  const OrderReviewCommentField({
    required this.label,
    required this.hintText,
    required this.controller,
    required this.onChanged,
    super.key,
  });

  final String label;
  final String hintText;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  State<OrderReviewCommentField> createState() => _OrderReviewCommentFieldState();
}

class _OrderReviewCommentFieldState extends State<OrderReviewCommentField> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    if (!mounted) return;
    setState(() => _isFocused = _focusNode.hasFocus);
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_onFocusChange)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _focusNode.requestFocus,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        constraints: const BoxConstraints(minHeight: 112),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.homeBg,
          borderRadius: BorderRadius.circular(AppRadius.input),
          border: Border.all(
            color: _isFocused ? AppColors.black : AppColors.authInputBorder,
            width: _isFocused ? 1.4 : 1.0,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.label,
              style: AppTextStyles.fs12w400.copyWith(color: AppColors.homeTextSecondary),
            ),
            const Gap(6),
            TextField(
              controller: widget.controller,
              focusNode: _focusNode,
              minLines: 3,
              maxLines: 5,
              textCapitalization: TextCapitalization.sentences,
              onChanged: widget.onChanged,
              cursorColor: AppColors.brandBrown,
              style: AppTextStyles.fs15w400.copyWith(color: AppColors.black, height: 1.4),
              decoration: InputDecoration(
                isCollapsed: true,
                filled: false,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                hintText: widget.hintText,
                hintStyle: AppTextStyles.fs15w400.copyWith(
                  color: AppColors.homeSearchHint,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

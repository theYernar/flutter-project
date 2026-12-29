import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class CheckoutLabeledInput extends StatefulWidget {
  const CheckoutLabeledInput({
    required this.label,
    required this.controller,
    required this.hintText,
    this.leadingPrefix,
    this.hasError = false,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.sentences,
    this.textInputAction,
    this.inputFormatters,
    this.obscureText = false,
    this.onChanged,
    super.key,
  });

  final String label;
  final TextEditingController controller;
  final String hintText;
  final String? leadingPrefix;
  final bool hasError;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final bool obscureText;
  final ValueChanged<String>? onChanged;

  @override
  State<CheckoutLabeledInput> createState() => _CheckoutLabeledInputState();
}

class _CheckoutLabeledInputState extends State<CheckoutLabeledInput> {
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
    final borderColor = widget.hasError
        ? AppColors.saleAccent
        : _isFocused
        ? AppColors.homeTextPrimary
        : AppColors.homeSearchChipBorder;
    final borderWidth = widget.hasError
        ? 1.5
        : _isFocused
        ? 1.3
        : 1.0;

    return GestureDetector(
      onTap: _focusNode.requestFocus,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(
          color: AppColors.homeBg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor, width: borderWidth),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.homeTextSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
            const Gap(4),
            Row(
              children: [
                if (widget.leadingPrefix != null)
                  ValueListenableBuilder<TextEditingValue>(
                    valueListenable: widget.controller,
                    builder: (_, value, _) {
                      final isActive = _isFocused || value.text.isNotEmpty;
                      return Text(
                        widget.leadingPrefix!,
                        style: TextStyle(
                          color: isActive ? AppColors.homeTextPrimary : AppColors.homeActionLink,
                          fontSize: 15.5,
                          fontWeight: FontWeight.w400,
                          height: 1.25,
                        ),
                      );
                    },
                  ),
                Expanded(
                  child: TextField(
                    controller: widget.controller,
                    focusNode: _focusNode,
                    keyboardType: widget.keyboardType,
                    textCapitalization: widget.textCapitalization,
                    textInputAction: widget.textInputAction,
                    inputFormatters: widget.inputFormatters,
                    obscureText: widget.obscureText,
                    onChanged: widget.onChanged,
                    cursorColor: AppColors.brandBrown,
                    style: const TextStyle(
                      color: AppColors.homeTextPrimary,
                      fontSize: 15.5,
                      fontWeight: FontWeight.w400,
                      height: 1.25,
                    ),
                    decoration: InputDecoration(
                      isCollapsed: true,
                      filled: false,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                      hintText: widget.hintText,
                      hintStyle: const TextStyle(
                        color: AppColors.homeSearchHint,
                        fontSize: 15.5,
                        fontWeight: FontWeight.w400,
                        height: 1.25,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

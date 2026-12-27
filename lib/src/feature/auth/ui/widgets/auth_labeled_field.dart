import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/theme/resources.dart';

class AuthLabeledField extends StatefulWidget {
  const AuthLabeledField({
    required this.label,
    required this.controller,
    this.hintText,
    this.leadingPrefix,
    this.hasError = false,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.textInputAction,
    this.inputFormatters,
    this.autofocus = false,
    this.obscureText = false,
    this.isPassword = false,
    this.onChanged,
    this.onSubmitted,
    super.key,
  });

  final String label;
  final TextEditingController controller;
  final String? hintText;
  final String? leadingPrefix;
  final bool hasError;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final bool autofocus;
  final bool obscureText;
  final bool isPassword;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onSubmitted;

  @override
  State<AuthLabeledField> createState() => _AuthLabeledFieldState();
}

class _AuthLabeledFieldState extends State<AuthLabeledField> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword || widget.obscureText;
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
        ? AppColors.black
        : AppColors.authInputBorder;
    final borderWidth = widget.hasError
        ? 1.5
        : _isFocused
        ? 1.4
        : 1.0;

    return GestureDetector(
      onTap: _focusNode.requestFocus,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        constraints: const BoxConstraints(minHeight: 68),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.homeBg,
          borderRadius: BorderRadius.circular(AppRadius.input),
          border: Border.all(color: borderColor, width: borderWidth),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.fs12w400.copyWith(color: AppColors.homeTextSecondary),
            ),
            const Gap(AppGaps.xs),
            Row(
              children: [
                if (widget.leadingPrefix != null)
                  ValueListenableBuilder<TextEditingValue>(
                    valueListenable: widget.controller,
                    builder: (_, value, _) {
                      final isActive = _isFocused || value.text.isNotEmpty;
                      return Text(
                        widget.leadingPrefix!,
                        style: AppTextStyles.fs17w400.copyWith(
                          color: isActive ? AppColors.black : AppColors.homeActionLink,
                          height: 1.25,
                        ),
                      );
                    },
                  ),
                Expanded(
                  child: TextField(
                    controller: widget.controller,
                    focusNode: _focusNode,
                    autofocus: widget.autofocus,
                    obscureText: _obscureText,
                    keyboardType: widget.keyboardType,
                    textCapitalization: widget.textCapitalization,
                    textInputAction: widget.textInputAction,
                    inputFormatters: widget.inputFormatters,
                    onChanged: widget.onChanged,
                    onSubmitted: (_) => widget.onSubmitted?.call(),
                    cursorColor: AppColors.brandBrown,
                    style: AppTextStyles.fs17w400.copyWith(color: AppColors.black, height: 1.25),
                    decoration: InputDecoration(
                      isCollapsed: true,
                      filled: false,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                      hintText: widget.hintText,
                      hintStyle: AppTextStyles.fs17w400.copyWith(
                        color: AppColors.homeSearchHint,
                        height: 1.25,
                      ),
                    ),
                  ),
                ),
                if (widget.isPassword)
                  GestureDetector(
                    onTap: () => setState(() => _obscureText = !_obscureText),
                    behavior: HitTestBehavior.opaque,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Icon(
                        _obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                        size: 20,
                        color: AppColors.homeTextSecondary,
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

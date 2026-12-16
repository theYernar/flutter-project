import 'package:flutter/material.dart';
import 'package:sartoria/src/core/constant/generated/assets.gen.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/core/utils/extensions/context_extension.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({
    required this.controller,
    required this.focusNode,
    required this.onBackTap,
    required this.onChanged,
    required this.onSubmitted,
    required this.onClearTap,
    required this.onCameraTap,
    this.hasText = false,
    super.key,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onBackTap;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;
  final VoidCallback onClearTap;
  final VoidCallback onCameraTap;
  final bool hasText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 16, 12),
      child: Row(
        children: [
          BouncyButton(
            onTap: onBackTap,
            child: const SizedBox(
              width: 36,
              height: 36,
              child: Center(
                child: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: AppColors.homeTextPrimary,
                  size: 19,
                ),
              ),
            ),
          ),
          const Gap(6),
          Expanded(
            child: Container(
              height: 46,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: AppColors.homeSearchFill,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Row(
                children: [
                  Assets.icons.search.svg(
                    width: 19,
                    height: 19,
                    colorFilter: const ColorFilter.mode(AppColors.homeActionLink, BlendMode.srcIn),
                  ),
                  const Gap(10),
                  Expanded(
                    child: TextField(
                      controller: controller,
                      focusNode: focusNode,
                      onChanged: onChanged,
                      onSubmitted: onSubmitted,
                      textInputAction: TextInputAction.search,
                      cursorColor: AppColors.brandBrown,
                      style: const TextStyle(
                        color: AppColors.homeTextPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                      ),
                      decoration: InputDecoration(
                        isCollapsed: true,
                        filled: false,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                        hintText: context.localized.searchHint,
                        hintStyle: const TextStyle(
                          color: AppColors.homeSearchHint,
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                  const Gap(8),
                  if (hasText)
                    BouncyButton(
                      onTap: onClearTap,
                      child: const Padding(
                        padding: EdgeInsets.all(4),
                        child: Icon(Icons.close_rounded, color: AppColors.homeActionLink, size: 19),
                      ),
                    )
                  else
                    BouncyButton(
                      onTap: onCameraTap,
                      child: const Padding(
                        padding: EdgeInsets.all(4),
                        child: Icon(
                          Icons.photo_camera_outlined,
                          color: AppColors.homeActionLink,
                          size: 21,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

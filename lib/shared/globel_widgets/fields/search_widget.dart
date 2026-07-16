import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/constants/asset_paths.dart';

class SearchWidget extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final String hintText;

  const SearchWidget({
    super.key,
    this.controller,
    this.onChanged,
    this.onTap,
    required this.hintText,
  });

  static const Color _placeholderGrey = Color(0xFF818181);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 50,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(45),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        onTap: onTap,
        style: theme.textTheme.bodyLarge?.copyWith(
          fontSize: 16,
          color: Colors.black87,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: theme.textTheme.bodyLarge?.copyWith(
            color: _placeholderGrey,
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
          suffixIcon: Padding(
            padding: const EdgeInsets.only(right: 16),
            child: SvgPicture.asset(
              AssetPaths.searchIcon,
              width: 18,
              height: 18,
              colorFilter: const ColorFilter.mode(
                _placeholderGrey,
                BlendMode.srcIn,
              ),
            ),
          ),
          suffixIconConstraints: const BoxConstraints(
            minWidth: 0,
            minHeight: 0,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.only(
            left: 20,
            right: 44,
            top: 14,
            bottom: 14,
          ),
        ),
      ),
    );
  }
}



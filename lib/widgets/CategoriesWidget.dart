import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../data/mock_catalog.dart';
import 'app_image.dart';

class CategoriesWidget extends StatelessWidget {
  const CategoriesWidget({super.key, this.selected, this.onSelected});
  final String? selected;
  final ValueChanged<String>? onSelected;
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 82,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: categories.length - 1,
      separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
      itemBuilder: (context, index) {
        final name = categories[index + 1];
        final active = selected == name;
        return InkWell(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          onTap: () => onSelected?.call(name),
          child: Container(
            width: 142,
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: active ? AppColors.primarySoft : AppColors.card,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(
                color: active ? AppColors.primary : AppColors.border,
              ),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  child: SizedBox(
                    width: 48,
                    height: 56,
                    child: AppNetworkImage(url: categoryImages[name]!),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}

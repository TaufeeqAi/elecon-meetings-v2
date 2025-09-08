// lib/features/navigation/presentation/widgets/breadcrumb_navigation.dart

import 'package:flutter/material.dart';
import '../../../../core/constant/dimensions.dart';

class BreadcrumbNavigation extends StatelessWidget {
  final List<BreadcrumbItem> items;
  final ValueChanged<BreadcrumbItem>? onItemTap;

  const BreadcrumbNavigation({
    super.key,
    required this.items,
    this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMedium,
        vertical: AppDimensions.paddingSmall,
      ),
      child: Row(
        children: _buildBreadcrumbs(context),
      ),
    );
  }

  List<Widget> _buildBreadcrumbs(BuildContext context) {
    final widgets = <Widget>[];

    for (int i = 0; i < items.length; i++) {
      final item = items[i];
      final isLast = i == items.length - 1;

      // Add breadcrumb item
      widgets.add(_buildBreadcrumbItem(context, item, isLast));

      // Add separator if not last
      if (!isLast) {
        widgets.add(_buildSeparator(context));
      }
    }

    return widgets;
  }

  Widget _buildBreadcrumbItem(
    BuildContext context,
    BreadcrumbItem item,
    bool isLast,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isLast ? null : () => onItemTap?.call(item),
        borderRadius: BorderRadius.circular(4),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 4,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (item.icon != null) ...[
                Icon(
                  item.icon,
                  size: 16,
                  color: isLast
                      ? Theme.of(context).colorScheme.onSurface
                      : Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 4),
              ],
              Text(
                item.title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isLast
                          ? Theme.of(context).colorScheme.onSurface
                          : Theme.of(context).colorScheme.primary,
                      fontWeight: isLast ? FontWeight.w600 : FontWeight.w400,
                      decoration: isLast ? null : TextDecoration.underline,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSeparator(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Icon(
        Icons.chevron_right,
        size: 16,
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
      ),
    );
  }
}

class BreadcrumbItem {
  final String title;
  final IconData? icon;
  final String? route;

  const BreadcrumbItem({
    required this.title,
    this.icon,
    this.route,
  });
}

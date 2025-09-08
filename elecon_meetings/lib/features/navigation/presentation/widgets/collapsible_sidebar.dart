// lib/features/navigation/presentation/widgets/collapsible_sidebar.dart

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../../../core/constant/dimensions.dart';

class CollapsibleSidebar extends HookWidget {
  final bool isCollapsed;
  final ValueChanged<bool> onToggle;
  final List<SidebarItem> items;
  final int currentIndex;
  final ValueChanged<int> onItemSelected;

  const CollapsibleSidebar({
    super.key,
    required this.isCollapsed,
    required this.onToggle,
    required this.items,
    required this.currentIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 300),
    );

    final widthAnimation = useMemoized(
      () => Tween<double>(begin: 240, end: 80).animate(
        CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
      ),
      [animationController],
    );

    useEffect(() {
      if (isCollapsed) {
        animationController.forward();
      } else {
        animationController.reverse();
      }
      return null;
    }, [isCollapsed]);

    return AnimatedBuilder(
      animation: animationController,
      builder: (context, child) {
        return Container(
          width: widthAnimation.value,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            border: Border(
              right: BorderSide(
                color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(2, 0),
              ),
            ],
          ),
          child: Column(
            children: [
              _buildHeader(context, widthAnimation.value),
              SizedBox(height: AppDimensions.paddingMedium),
              Expanded(
                child: _buildNavItems(context, widthAnimation.value),
              ),
              _buildFooter(context, widthAnimation.value),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context, double width) {
    final showText = width > 120;

    return Container(
      padding: EdgeInsets.all(AppDimensions.paddingMedium),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.electrical_services,
              color: Colors.white,
              size: 24,
            ),
          ),
          if (showText) ...[
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Elecon Meetings',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
          IconButton(
            onPressed: () => onToggle(!isCollapsed),
            icon: Icon(
              isCollapsed ? Icons.chevron_right : Icons.chevron_left,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItems(BuildContext context, double width) {
    final showText = width > 120;

    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingSmall),
      itemCount: items.length,
      separatorBuilder: (context, index) =>
          SizedBox(height: AppDimensions.paddingSmall),
      itemBuilder: (context, index) {
        final item = items[index];
        final isSelected = index == currentIndex;

        return Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => onItemSelected(index),
            borderRadius: BorderRadius.circular(8),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 12,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? Theme.of(context).colorScheme.primaryContainer
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(
                    item.icon,
                    color: isSelected
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context).colorScheme.onSurface,
                    size: 22,
                  ),
                  if (showText) ...[
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        item.title,
                        style: TextStyle(
                          color: isSelected
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context).colorScheme.onSurface,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w400,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (item.badgeCount > 0)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          item.badgeCount.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildFooter(BuildContext context, double width) {
    final showText = width > 120;

    return Container(
      padding: EdgeInsets.all(AppDimensions.paddingMedium),
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: Theme.of(context).colorScheme.primary,
            child: const Icon(
              Icons.person,
              color: Colors.white,
              size: 18,
            ),
          ),
          if (showText) ...[
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'John Doe',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    'Manager',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context)
                              .colorScheme
                              .onSurface
                              .withValues(alpha: 0.6),
                        ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class SidebarItem {
  final String title;
  final IconData icon;
  final int badgeCount;
  final String? route;

  const SidebarItem({
    required this.title,
    required this.icon,
    this.badgeCount = 0,
    this.route,
  });
}

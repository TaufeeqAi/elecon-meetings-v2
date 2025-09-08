// lib/features/dashboard/presentation/widgets/quick_actions_bar.dart

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../domain/entities/dashboard_data.dart';
import '../../../../shared/widgets/animations/scale_animation.dart';
import '../../../../core/constant/dimensions.dart';

class QuickActionsBar extends HookWidget {
  final List<QuickAction> actions;
  final bool isLoading;

  const QuickActionsBar({
    super.key,
    required this.actions,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return _buildLoadingActions();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        SizedBox(height: AppDimensions.paddingMedium),
        SizedBox(
          height: 100,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: actions.length,
            separatorBuilder: (context, index) =>
                SizedBox(width: AppDimensions.paddingSmall),
            itemBuilder: (context, index) {
              final action = actions[index];
              return ScaleAnimation(
                delay: Duration(milliseconds: index * 100),
                child: _buildActionButton(context, action),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildLoadingActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 24,
          width: 120,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        SizedBox(height: AppDimensions.paddingMedium),
        SizedBox(
          height: 100,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: 4,
            separatorBuilder: (context, index) =>
                SizedBox(width: AppDimensions.paddingSmall),
            itemBuilder: (context, index) => Container(
              width: 80,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(BuildContext context, QuickAction action) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: action.isEnabled ? () => _onActionTap(action) : null,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 80,
          padding: EdgeInsets.all(AppDimensions.paddingSmall),
          decoration: BoxDecoration(
            color: action.isEnabled
                ? Theme.of(context).colorScheme.primaryContainer
                : Colors.grey[200],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: action.isEnabled
                  ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.3)
                  : Colors.grey[300]!,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                children: [
                  Icon(
                    _getIconData(action.icon),
                    size: 28,
                    color: action.isEnabled
                        ? Theme.of(context).colorScheme.primary
                        : Colors.grey,
                  ),
                  if (action.badgeCount != null && action.badgeCount! > 0)
                    Positioned(
                      right: -2,
                      top: -2,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        child: Text(
                          action.badgeCount!.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                action.title,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: action.isEnabled
                          ? Theme.of(context).colorScheme.onPrimaryContainer
                          : Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getIconData(String iconName) {
    switch (iconName.toLowerCase()) {
      case 'add':
        return Icons.add;
      case 'upload':
        return Icons.upload;
      case 'calendar':
        return Icons.calendar_today;
      case 'analytics':
        return Icons.analytics;
      case 'settings':
        return Icons.settings;
      case 'chat':
        return Icons.chat;
      default:
        return Icons.help;
    }
  }

  void _onActionTap(QuickAction action) {
    // Handle navigation based on action.route
    // This would typically use Go Router
  }
}

// lib/features/navigation/presentation/pages/main_scaffold.dart
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class MainScaffold extends HookConsumerWidget {
  const MainScaffold({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pageController = usePageController();
    final currentIndex = useState(0);
    final isDesktop = MediaQuery.of(context).size.width > 1024;
    final isTablet = MediaQuery.of(context).size.width > 768 && 
                     MediaQuery.of(context).size.width <= 1024;
    
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 300),
    );

    useEffect(() {
      animationController.forward();
      return null;
    }, []);

    // Mock user role - in real app this would come from auth provider
    final isManager = true; // useState(false);

    void onDestinationSelected(int index) {
      currentIndex.value = index;
      pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }

    if (isDesktop) {
      return _DesktopLayout(
        currentIndex: currentIndex.value,
        onDestinationSelected: onDestinationSelected,
        isManager: isManager,
        animationController: animationController,
      );
    } else if (isTablet) {
      return _TabletLayout(
        currentIndex: currentIndex.value,
        onDestinationSelected: onDestinationSelected,
        isManager: isManager,
        animationController: animationController,
      );
    } else {
      return _MobileLayout(
        pageController: pageController,
        currentIndex: currentIndex.value,
        onDestinationSelected: onDestinationSelected,
        isManager: isManager,
        animationController: animationController,
      );
    }
  }
}

class _DesktopLayout extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;
  final bool isManager;
  final AnimationController animationController;

  const _DesktopLayout({
    required this.currentIndex,
    required this.onDestinationSelected,
    required this.isManager,
    required this.animationController,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(-1, 0),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animationController,
              curve: Curves.easeOut,
            )),
            child: _CollapsibleSidebar(
              currentIndex: currentIndex,
              onDestinationSelected: onDestinationSelected,
              isManager: isManager,
            ),
          ),
          Expanded(
            child: FadeTransition(
              opacity: animationController,
              child: _getPage(currentIndex, isManager),
            ),
          ),
        ],
      ),
    );
  }
}

class _TabletLayout extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;
  final bool isManager;
  final AnimationController animationController;

  const _TabletLayout({
    required this.currentIndex,
    required this.onDestinationSelected,
    required this.isManager,
    required this.animationController,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(-1, 0),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animationController,
              curve: Curves.easeOut,
            )),
            child: NavigationRail(
              selectedIndex: currentIndex,
              onDestinationSelected: onDestinationSelected,
              extended: true,
              backgroundColor: Theme.of(context).colorScheme.surface,
              selectedIconTheme: IconThemeData(
                color: Theme.of(context).colorScheme.primary,
              ),
              selectedLabelTextStyle: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
              destinations: _getNavigationDestinations(isManager),
            ),
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(
            child: FadeTransition(
              opacity: animationController,
              child: _getPage(currentIndex, isManager),
            ),
          ),
        ],
      ),
    );
  }
}

class _MobileLayout extends StatelessWidget {
  final PageController pageController;
  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;
  final bool isManager;
  final AnimationController animationController;

  const _MobileLayout({
    required this.pageController,
    required this.currentIndex,
    required this.onDestinationSelected,
    required this.isManager,
    required this.animationController,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: pageController,
        onPageChanged: (index) {
          // This would be handled by the parent component
        },
        children: _getPages(isManager),
      ),
      bottomNavigationBar: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 1),
          end: Offset.zero,
        ).animate(CurvedAnimation(
          parent: animationController,
          curve: Curves.easeOut,
        )),
        child: _AnimatedBottomBar(
          currentIndex: currentIndex,
          onDestinationSelected: onDestinationSelected,
          isManager: isManager,
        ),
      ),
    );
  }
}

class _CollapsibleSidebar extends HookWidget {
  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;
  final bool isManager;

  const _CollapsibleSidebar({
    required this.currentIndex,
    required this.onDestinationSelected,
    required this.isManager,
  });

  @override
  Widget build(BuildContext context) {
    final isExpanded = useState(true);
    final hoverIndex = useState<int?>(null);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: isExpanded.value ? 280 : 80,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(2, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          // Logo and Header
          Container(
            height: 120,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Theme.of(context).colorScheme.primary,
                        Theme.of(context).colorScheme.secondary,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.meeting_room,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                if (isExpanded.value) ...[
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Elecon Meetings',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          isManager ? 'Manager Portal' : 'Attendee Portal',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                IconButton(
                  onPressed: () => isExpanded.value = !isExpanded.value,
                  icon: AnimatedRotation(
                    turns: isExpanded.value ? 0 : 0.5,
                    duration: const Duration(milliseconds: 300),
                    child: const Icon(Icons.chevron_left),
                  ),
                ),
              ],
            ),
          ),
          const Divider(),
          
          // Navigation Items
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: _getNavigationItems(isManager).length,
              itemBuilder: (context, index) {
                final item = _getNavigationItems(isManager)[index];
                final isSelected = index == currentIndex;
                final isHovered = hoverIndex.value == index;

                return MouseRegion(
                  onEnter: (_) => hoverIndex.value = index,
                  onExit: (_) => hoverIndex.value = null,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(vertical: 2),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Theme.of(context).colorScheme.primary.withOpacity(0.1)
                          : isHovered
                              ? Theme.of(context).colorScheme.primary.withOpacity(0.05)
                              : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      border: isSelected
                          ? Border.all(
                              color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                            )
                          : null,
                    ),
                    child: ListTile(
                      onTap: () => onDestinationSelected(index),
                      leading: AnimatedScale(
                        scale: isSelected ? 1.1 : 1.0,
                        duration: const Duration(milliseconds: 200),
                        child: Icon(
                          item['icon'],
                          color: isSelected
                              ? Theme.of(context).colorScheme.primary
                              : Colors.grey[600],
                        ),
                      ),
                      title: isExpanded.value
                          ? Text(
                              item['label'],
                              style: TextStyle(
                                color: isSelected
                                    ? Theme.of(context).colorScheme.primary
                                    : null,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.normal,
                              ),
                            )
                          : null,
                      trailing: isExpanded.value && item['badge'] != null
                          ? Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.error,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                item['badge'].toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )
                          : null,
                    ),
                  ),
                );
              },
            ),
          ),
          
          // User Profile Section
          const Divider(),
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  child: const Icon(
                    Icons.person,
                    color: Colors.white,
                  ),
                ),
                if (isExpanded.value) ...[
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Alex Johnson',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'alex@company.com',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey[600],
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  PopupMenuButton(
                    icon: const Icon(Icons.more_vert),
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'profile',
                        child: Text('Profile'),
                      ),
                      const PopupMenuItem(
                        value: 'settings',
                        child: Text('Settings'),
                      ),
                      const PopupMenuItem(
                        value: 'logout',
                        child: Text('Logout'),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AnimatedBottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;
  final bool isManager;

  const _AnimatedBottomBar({
    required this.currentIndex,
    required this.onDestinationSelected,
    required this.isManager,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(
              _getNavigationItems(isManager).length,
              (index) {
                final item = _getNavigationItems(isManager)[index];
                final isSelected = index == currentIndex;
                
                return Expanded(
                  child: GestureDetector(
                    onTap: () => onDestinationSelected(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Theme.of(context).colorScheme.primary.withOpacity(0.1)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Stack(
                            children: [
                              AnimatedScale(
                                scale: isSelected ? 1.2 : 1.0,
                                duration: const Duration(milliseconds: 300),
                                child: Icon(
                                  item['icon'],
                                  color: isSelected
                                      ? Theme.of(context).colorScheme.primary
                                      : Colors.grey[600],
                                  size: 24,
                                ),
                              ),
                              if (item['badge'] != null)
                                Positioned(
                                  right: -6,
                                  top: -6,
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).colorScheme.error,
                                      shape: BoxShape.circle,
                                    ),
                                    constraints: const BoxConstraints(
                                      minWidth: 16,
                                      minHeight: 16,
                                    ),
                                    child: Text(
                                      item['badge'].toString(),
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
                          AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 300),
                            style: TextStyle(
                              fontSize: isSelected ? 12 : 11,
                              color: isSelected
                                  ? Theme.of(context).colorScheme.primary
                                  : Colors.grey[600],
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                            ),
                            child: Text(item['label']),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

// Helper functions and data
List<NavigationRailDestination> _getNavigationDestinations(bool isManager) {
  final items = _getNavigationItems(isManager);
  return items.map((item) => NavigationRailDestination(
    icon: Icon(item['icon']),
    selectedIcon: Icon(item['icon']),
    label: Text(item['label']),
  )).toList();
}

List<Map<String, dynamic>> _getNavigationItems(bool isManager) {
  if (isManager) {
    return [
      {'icon': Icons.dashboard, 'label': 'Dashboard', 'badge': null},
      {'icon': Icons.meeting_room, 'label': 'Meetings', 'badge': 3},
      {'icon': Icons.analytics, 'label': 'Analytics', 'badge': null},
      {'icon': Icons.chat, 'label': 'AI Chat', 'badge': 1},
      {'icon': Icons.settings, 'label': 'Settings', 'badge': null},
    ];
  } else {
    return [
      {'icon': Icons.home, 'label': 'Home', 'badge': null},
      {'icon': Icons.meeting_room, 'label': 'Meetings', 'badge': 2},
      {'icon': Icons.upload, 'label': 'Upload', 'badge': null},
      {'icon': Icons.chat, 'label': 'AI Chat', 'badge': null},
      {'icon': Icons.person, 'label': 'Profile', 'badge': null},
    ];
  }
}

List<Widget> _getPages(bool isManager) {
  if (isManager) {
    return [
      const ManagerDashboard(),
      const Center(child: Text('Meetings Page')), // Placeholder
      const Center(child: Text('Analytics Page')), // Placeholder
      const Center(child: Text('AI Chat Page')), // Placeholder
      const Center(child: Text('Settings Page')), // Placeholder
    ];
  } else {
    return [
      const AttendeeDashboard(),
      const Center(child: Text('Meetings Page')), // Placeholder
      const Center(child: Text('Upload Page')), // Placeholder
      const Center(child: Text('AI Chat Page')), // Placeholder
      const Center(child: Text('Profile Page')), // Placeholder
    ];
  }
}

Widget _getPage(int index, bool isManager) {
  final pages = _getPages(isManager);
  return pages[index];
}
                  const SizedBox(width: 4),
                  Text(
                    meeting['date'],
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(width: 16),
                  Icon(
                    Icons.timer,
                    size: 16,
                    color: Colors.grey[600],
                  ),
                  const SizedBox(width: 4),
                  Text(
                    meeting['duration'],
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(width: 16),
                  Icon(
                    Icons.people,
                    size: 16,
                    color: Colors.grey[600],
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${meeting['participants']}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String status;

  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    String text;
    
    switch (status) {
      case 'completed':
        color = Colors.green;
        text = 'Completed';
        break;
      case 'processing':
        color = Colors.orange;
        text = 'Processing';
        break;
      case 'error':
        color = Colors.red;
        text = 'Error';
        break;
      default:
        color = Colors.grey;
        text = 'Unknown';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
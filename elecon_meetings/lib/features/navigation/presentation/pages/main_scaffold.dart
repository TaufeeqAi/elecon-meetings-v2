// lib/features/navigation/presentation/pages/main_scaffold.dart

import 'package:elecon_meetings/features/dashboard/presentation/pages/attendee_dashboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../widgets/animated_bottom_bar.dart';
import '../widgets/collapsible_sidebar.dart';
import '../widgets/breadcrumb_navigation.dart';
import '../../../../shared/widgets/layouts/responsive_layout.dart';

class MainScaffold extends HookWidget {
  const MainScaffold({super.key});

  @override
  Widget build(BuildContext context) {
    final currentIndex = useState(0);
    final sidebarCollapsed = useState(false);
    final breadcrumbs = useState<List<BreadcrumbItem>>([
      const BreadcrumbItem(title: 'Dashboard', icon: Icons.dashboard),
    ]);

    final pages = [
      const AttendeeDashboard(),
      const Center(child: Text('Meetings')),
      const Center(child: Text('Analytics')),
      const Center(child: Text('Chat')),
      const Center(child: Text('Settings')),
    ];

    final bottomBarItems = [
      const BottomBarItem(
        label: 'Dashboard',
        icon: Icons.dashboard_outlined,
        activeIcon: Icons.dashboard,
      ),
      const BottomBarItem(
        label: 'Meetings',
        icon: Icons.video_call_outlined,
        activeIcon: Icons.video_call,
        badgeCount: 3,
      ),
      const BottomBarItem(
        label: 'Analytics',
        icon: Icons.analytics_outlined,
        activeIcon: Icons.analytics,
      ),
      const BottomBarItem(
        label: 'Chat',
        icon: Icons.chat_outlined,
        activeIcon: Icons.chat,
        badgeCount: 5,
      ),
      const BottomBarItem(
        label: 'Settings',
        icon: Icons.settings_outlined,
        activeIcon: Icons.settings,
      ),
    ];

    final sidebarItems = [
      const SidebarItem(title: 'Dashboard', icon: Icons.dashboard),
      const SidebarItem(
          title: 'Meetings', icon: Icons.video_call, badgeCount: 3),
      const SidebarItem(title: 'Analytics', icon: Icons.analytics),
      const SidebarItem(title: 'Chat', icon: Icons.chat, badgeCount: 5),
      const SidebarItem(title: 'Settings', icon: Icons.settings),
    ];

    return ResponsiveLayout(
      mobile: _buildMobileLayout(
        currentIndex: currentIndex,
        pages: pages,
        bottomBarItems: bottomBarItems,
        breadcrumbs: breadcrumbs,
      ),
      tablet: _buildTabletLayout(
        currentIndex: currentIndex,
        sidebarCollapsed: sidebarCollapsed,
        pages: pages,
        sidebarItems: sidebarItems,
        breadcrumbs: breadcrumbs,
      ),
      desktop: _buildDesktopLayout(
        currentIndex: currentIndex,
        sidebarCollapsed: sidebarCollapsed,
        pages: pages,
        sidebarItems: sidebarItems,
        breadcrumbs: breadcrumbs,
      ),
    );
  }

  Widget _buildMobileLayout({
    required ValueNotifier<int> currentIndex,
    required List<Widget> pages,
    required List<BottomBarItem> bottomBarItems,
    required ValueNotifier<List<BreadcrumbItem>> breadcrumbs,
  }) {
    return Scaffold(
      body: Column(
        children: [
          if (breadcrumbs.value.length > 1)
            BreadcrumbNavigation(
              items: breadcrumbs.value,
              onItemTap: (item) {
                // Handle breadcrumb navigation
              },
            ),
          Expanded(child: pages[currentIndex.value]),
        ],
      ),
      bottomNavigationBar: AnimatedBottomBar(
        currentIndex: currentIndex.value,
        onTap: (index) {
          currentIndex.value = index;
          _updateBreadcrumbs(index, breadcrumbs);
        },
        items: bottomBarItems,
      ),
    );
  }

  Widget _buildTabletLayout({
    required ValueNotifier<int> currentIndex,
    required ValueNotifier<bool> sidebarCollapsed,
    required List<Widget> pages,
    required List<SidebarItem> sidebarItems,
    required ValueNotifier<List<BreadcrumbItem>> breadcrumbs,
  }) {
    return Scaffold(
      body: Row(
        children: [
          CollapsibleSidebar(
            isCollapsed: sidebarCollapsed.value,
            onToggle: (collapsed) => sidebarCollapsed.value = collapsed,
            items: sidebarItems,
            currentIndex: currentIndex.value,
            onItemSelected: (index) {
              currentIndex.value = index;
              _updateBreadcrumbs(index, breadcrumbs);
            },
          ),
          Expanded(
            child: Column(
              children: [
                if (breadcrumbs.value.length > 1)
                  BreadcrumbNavigation(
                    items: breadcrumbs.value,
                    onItemTap: (item) {
                      // Handle breadcrumb navigation
                    },
                  ),
                Expanded(child: pages[currentIndex.value]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout({
    required ValueNotifier<int> currentIndex,
    required ValueNotifier<bool> sidebarCollapsed,
    required List<Widget> pages,
    required List<SidebarItem> sidebarItems,
    required ValueNotifier<List<BreadcrumbItem>> breadcrumbs,
  }) {
    return Scaffold(
      body: Row(
        children: [
          CollapsibleSidebar(
            isCollapsed: sidebarCollapsed.value,
            onToggle: (collapsed) => sidebarCollapsed.value = collapsed,
            items: sidebarItems,
            currentIndex: currentIndex.value,
            onItemSelected: (index) {
              currentIndex.value = index;
              _updateBreadcrumbs(index, breadcrumbs);
            },
          ),
          Expanded(
            child: Column(
              children: [
                BreadcrumbNavigation(
                  items: breadcrumbs.value,
                  onItemTap: (item) {
                    // Handle breadcrumb navigation
                  },
                ),
                Expanded(child: pages[currentIndex.value]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _updateBreadcrumbs(
      int index, ValueNotifier<List<BreadcrumbItem>> breadcrumbs) {
    final pageNames = [
      'Dashboard',
      'Meetings',
      'Analytics',
      'Chat',
      'Settings'
    ];
    final icons = [
      Icons.dashboard,
      Icons.video_call,
      Icons.analytics,
      Icons.chat,
      Icons.settings,
    ];

    breadcrumbs.value = [
      BreadcrumbItem(title: pageNames[index], icon: icons[index]),
    ];
  }
}

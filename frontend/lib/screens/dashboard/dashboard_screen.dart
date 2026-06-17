import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../models/farm_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/farm_provider.dart';
import '../../providers/notification_provider.dart';
import '../farms/farms_screen.dart';
import '../users/users_screen.dart';
import '../farm_updates/farm_updates_screen.dart';
import '../notifications/notifications_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadData());
  }

  Future<void> _loadData() async {
    final auth = context.read<AuthProvider>();
    final isAdmin = auth.isAdmin;
    await context
        .read<FarmProvider>()
        .loadFarms(myFarmsOnly: !isAdmin);
    await context.read<NotificationProvider>().loadNotifications();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final isAdmin = auth.isAdmin;

    final List<_NavItem> navItems = [
      const _NavItem(Icons.dashboard_outlined, Icons.dashboard, 'Home'),
      const _NavItem(Icons.agriculture_outlined, Icons.agriculture, 'Farms'),
      const _NavItem(Icons.assignment_outlined, Icons.assignment, 'Updates'),
      if (isAdmin)
        const _NavItem(Icons.people_outline, Icons.people, 'Users'),
      const _NavItem(Icons.notifications_outlined, Icons.notifications, 'Alerts'),
    ];

    final pages = [
      const _HomeTab(),
      const FarmsScreen(),
      const FarmUpdatesScreen(),
      if (isAdmin) const UsersScreen(),
      const NotificationsScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        items: navItems
            .map((n) => BottomNavigationBarItem(
                  icon: Icon(n.outlinedIcon),
                  activeIcon: Icon(n.filledIcon),
                  label: n.label,
                ))
            .toList(),
      ),
    );
  }
}

class _NavItem {
  final IconData outlinedIcon;
  final IconData filledIcon;
  final String label;
  const _NavItem(this.outlinedIcon, this.filledIcon, this.label);
}

class _HomeTab extends StatelessWidget {
  const _HomeTab();

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final farms = context.watch<FarmProvider>();
    final notifs = context.watch<NotificationProvider>();

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: const Text('GreenField Farm Care'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: () {
              context.read<FarmProvider>().loadFarms(myFarmsOnly: !auth.isAdmin);
              context.read<NotificationProvider>().loadNotifications();
            },
          ),
          PopupMenuButton<String>(
            icon: const CircleAvatar(
              backgroundColor: Colors.white24,
              child: Icon(Icons.person, color: Colors.white, size: 20),
            ),
            onSelected: (v) async {
              if (v == 'logout') {
                await context.read<AuthProvider>().logout();
                if (context.mounted) {
                  Navigator.of(context).pushReplacementNamed('/login');
                }
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                enabled: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      auth.userName,
                      style: const TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 14),
                    ),
                    Text(
                      auth.userRole,
                      style: const TextStyle(
                          color: AppTheme.primaryGreen, fontSize: 12),
                    ),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout, size: 18, color: AppTheme.errorRed),
                    SizedBox(width: 8),
                    Text('Logout',
                        style: TextStyle(color: AppTheme.errorRed)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: RefreshIndicator(
        color: AppTheme.primaryGreen,
        onRefresh: () async {
          await context
              .read<FarmProvider>()
              .loadFarms(myFarmsOnly: !auth.isAdmin);
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _WelcomeBanner(name: auth.userName, role: auth.userRole),
              const SizedBox(height: 20),
              _StatsRow(farms: farms, notifs: notifs),
              const SizedBox(height: 20),
              const Text(
                'Quick Actions',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              _QuickActions(isAdmin: auth.isAdmin, isFieldStaff: auth.isFieldStaff),
              const SizedBox(height: 20),
              if (farms.farms.isNotEmpty) ...[
                const Text(
                  'Recent Farms',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                ...farms.farms.take(3).map((f) => _FarmTile(farm: f)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _WelcomeBanner extends StatelessWidget {
  final String name;
  final String role;
  const _WelcomeBanner({required this.name, required this.role});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.primaryGreen, AppTheme.lightGreen],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.wb_sunny, color: Colors.amber, size: 36),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello, $name!',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  role.replaceAll('_', ' '),
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.agriculture, color: Colors.white54, size: 40),
        ],
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  final FarmProvider farms;
  final NotificationProvider notifs;
  const _StatsRow({required this.farms, required this.notifs});

  @override
  Widget build(BuildContext context) {
    final activeFarms =
        farms.farms.where((f) => f.status == 'ACTIVE').length;
    return Row(
      children: [
        Expanded(
            child: _StatCard(
                icon: Icons.agriculture,
                label: 'Total Farms',
                value: '${farms.farms.length}',
                color: AppTheme.primaryGreen)),
        const SizedBox(width: 12),
        Expanded(
            child: _StatCard(
                icon: Icons.check_circle,
                label: 'Active',
                value: '$activeFarms',
                color: const Color(0xFF1565C0))),
        const SizedBox(width: 12),
        Expanded(
            child: _StatCard(
                icon: Icons.notifications,
                label: 'Alerts',
                value: '${notifs.notifications.length}',
                color: AppTheme.accentAmber)),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  const _StatCard(
      {required this.icon,
      required this.label,
      required this.value,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                  fontSize: 22, fontWeight: FontWeight.w800, color: color),
            ),
            Text(
              label,
              style: const TextStyle(
                  fontSize: 11, color: AppTheme.textSecondary),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  final bool isAdmin;
  final bool isFieldStaff;
  const _QuickActions({required this.isAdmin, required this.isFieldStaff});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: [
        _ActionTile(
          icon: Icons.agriculture,
          label: 'Farms',
          color: AppTheme.primaryGreen,
          onTap: () => Navigator.of(context).pushNamed('/farms'),
        ),
        if (isFieldStaff || isAdmin)
          _ActionTile(
            icon: Icons.add_task,
            label: 'Add Update',
            color: const Color(0xFF0277BD),
            onTap: () => Navigator.of(context).pushNamed('/farm-updates/add'),
          ),
        _ActionTile(
          icon: Icons.videocam,
          label: 'Cameras',
          color: const Color(0xFF6A1B9A),
          onTap: () => Navigator.of(context).pushNamed('/cameras'),
        ),
        _ActionTile(
          icon: Icons.notifications,
          label: 'Alerts',
          color: AppTheme.accentAmber,
          onTap: () => Navigator.of(context).pushNamed('/notifications'),
        ),
        if (isAdmin)
          _ActionTile(
            icon: Icons.people,
            label: 'Users',
            color: const Color(0xFF00838F),
            onTap: () => Navigator.of(context).pushNamed('/users'),
          ),
      ],
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _ActionTile(
      {required this.icon,
      required this.label,
      required this.color,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.12),
              radius: 24,
              child: Icon(icon, color: color, size: 26),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                  fontSize: 12, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _FarmTile extends StatelessWidget {
  final FarmModel farm;
  const _FarmTile({required this.farm});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: AppTheme.backgroundLight,
          child:
              Icon(Icons.agriculture, color: AppTheme.primaryGreen),
        ),
        title: Text(farm.name,
            style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(farm.location,
            style: const TextStyle(
                fontSize: 12, color: AppTheme.textSecondary)),
        trailing: Container(
          padding:
              const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: farm.status == 'ACTIVE'
                ? AppTheme.primaryGreen.withOpacity(0.1)
                : Colors.grey.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            farm.status,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: farm.status == 'ACTIVE'
                  ? AppTheme.primaryGreen
                  : Colors.grey,
            ),
          ),
        ),
        onTap: () => Navigator.of(context)
            .pushNamed('/farms/${farm.id}', arguments: farm),
      ),
    );
  }
}

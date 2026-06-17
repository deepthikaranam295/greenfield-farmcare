import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/loading_widget.dart';
import '../../models/user_model.dart';
import '../../services/user_service.dart';
import 'user_detail_screen.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  List<UserModel> _users = [];
  bool _isLoading = false;
  String? _error;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    final res = await UserService.getUsers();
    setState(() {
      _isLoading = false;
      if (res.success && res.data != null) {
        _users = res.data!;
      } else {
        _error = res.message;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _users.where((u) {
      return _searchQuery.isEmpty ||
          u.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          u.email.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: const Text('Users'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _load,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => _searchQuery = v),
              decoration: InputDecoration(
                hintText: 'Search users...',
                prefixIcon: const Icon(Icons.search,
                    color: AppTheme.primaryGreen),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () =>
                            setState(() => _searchQuery = ''),
                      )
                    : null,
              ),
            ),
          ),
          Expanded(
            child: _isLoading
                ? const LoadingWidget()
                : _error != null
                    ? ErrorState(message: _error!, onRetry: _load)
                    : filtered.isEmpty
                        ? const EmptyState(
                            message: 'No users found',
                            icon: Icons.people_outline)
                        : RefreshIndicator(
                            color: AppTheme.primaryGreen,
                            onRefresh: _load,
                            child: ListView.builder(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 4),
                              itemCount: filtered.length,
                              itemBuilder: (_, i) =>
                                  _UserCard(user: filtered[i]),
                            ),
                          ),
          ),
        ],
      ),
    );
  }
}

class _UserCard extends StatelessWidget {
  final UserModel user;
  const _UserCard({required this.user});

  @override
  Widget build(BuildContext context) {
    final roleColor = _roleColor(user.role);
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: roleColor.withOpacity(0.12),
          child: Text(
            user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
            style: TextStyle(
                color: roleColor, fontWeight: FontWeight.w700),
          ),
        ),
        title: Text(user.name,
            style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(user.email,
                style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 2),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: roleColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    user.role.replaceAll('_', ' '),
                    style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: roleColor),
                  ),
                ),
                const SizedBox(width: 6),
                if (!user.isActive)
                  const Text(
                    'INACTIVE',
                    style: TextStyle(
                        fontSize: 10,
                        color: AppTheme.errorRed,
                        fontWeight: FontWeight.w600),
                  ),
              ],
            ),
          ],
        ),
        trailing: const Icon(Icons.chevron_right,
            color: AppTheme.textSecondary),
        isThreeLine: true,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
              builder: (_) => UserDetailScreen(user: user)),
        ),
      ),
    );
  }

  Color _roleColor(String role) {
    switch (role) {
      case 'SUPER_ADMIN':
        return const Color(0xFFD32F2F);
      case 'ADMIN':
        return const Color(0xFF1565C0);
      case 'FIELD_STAFF':
        return const Color(0xFF2E7D32);
      case 'CUSTOMER':
        return const Color(0xFF6A1B9A);
      default:
        return AppTheme.textSecondary;
    }
  }
}

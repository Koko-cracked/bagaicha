import 'package:bagaicha/common/widgets/list_tiles.dart';
import 'package:bagaicha/core/providers/auth_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AccountScreen extends ConsumerStatefulWidget {
  const AccountScreen({super.key});

  @override
  ConsumerState<AccountScreen> createState() => AccountScreenState();
}

class AccountScreenState extends ConsumerState<AccountScreen> {
  @override
  Widget build(BuildContext context) {
    final authNotifier = ref.read(authProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Account Settings',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authNotifier.signOut();
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      body: ListView(
        // Use ListView instead of Column + SingleChildScrollView
        padding: const EdgeInsets.all(16.0),
        children: [
          ListTiles(
            leadingIcon: Icons.person,
            icon: Icons.arrow_forward_ios, // Better icon
            title: 'Profile',
            onTap: () {
              // Use pushNamed instead of pushReplacementNamed to allow back navigation
              Navigator.pushNamed(context, '/userProfile');
            },
          ),
          // Add more settings options here
          const SizedBox(height: 16),
          ListTiles(
            leadingIcon: Icons.notifications,
            icon: Icons.arrow_forward_ios,
            title: 'Notifications',
            onTap: () {
              // Navigator.pushNamed(context, '/notifications');
            },
          ),
          ListTiles(
            leadingIcon: Icons.security,
            icon: Icons.arrow_forward_ios,
            title: 'Privacy & Security',
            onTap: () {
              // Navigator.pushNamed(context, '/privacy');
            },
          ),
          ListTiles(
            leadingIcon: Icons.help,
            icon: Icons.arrow_forward_ios,
            title: 'Help & Support',
            onTap: () {
              // Navigator.pushNamed(context, '/help');
            },
          ),
          ListTiles(
            leadingIcon: Icons.info,
            icon: Icons.arrow_forward_ios,
            title: 'About',
            onTap: () {
              // Navigator.pushNamed(context, '/about');
            },
          ),
        ],
      ),
    );
  }
}

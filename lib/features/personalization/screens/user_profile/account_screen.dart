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
    final authNotifier = ref.watch(authProvider.notifier);
    return Center(
      child: TextButton(
        onPressed: () async {
          await authNotifier.signOut();
          Navigator.pushReplacementNamed(context, '/login');
        },
        child: Text(
          'Account Screen',
          style: Theme.of(context).textTheme.displayMedium,
        ),
      ),
    );
  }
}

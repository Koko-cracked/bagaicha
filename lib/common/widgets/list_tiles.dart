import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ListTiles extends ConsumerWidget {
  final IconData leadingIcon;
  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  const ListTiles({
    super.key,
    required this.leadingIcon,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: CircleAvatar(child: Icon(leadingIcon)),
        title: Text(title, style: Theme.of(context).textTheme.bodyLarge),
        trailing: IconButton(onPressed: onTap, icon: Icon(icon)),
        onTap: onTap, // Make the entire tile tappable
      ),
    );
  }
}

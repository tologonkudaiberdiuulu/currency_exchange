import 'package:flutter/material.dart';

class BrandAppBar extends StatelessWidget implements PreferredSizeWidget {
  const BrandAppBar({this.actions, super.key});

  final List<Widget>? actions;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppBar(
      titleSpacing: 16,
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.currency_exchange, color: scheme.primary, size: 24),
          const SizedBox(width: 10),
          Text(
            'SomExchange',
            style: Theme.of(
              context,
            ).appBarTheme.titleTextStyle?.copyWith(fontSize: 20),
          ),
        ],
      ),
      actions: actions,
    );
  }
}

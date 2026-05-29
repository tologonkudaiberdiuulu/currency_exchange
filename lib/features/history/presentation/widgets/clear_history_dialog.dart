import 'package:currency_exchange/core/extensions.dart';
import 'package:flutter/material.dart';

class ClearHistoryDialog extends StatelessWidget {
  const ClearHistoryDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AlertDialog(
      icon: Icon(Icons.delete_sweep_outlined, color: scheme.error),
      title: Text(context.tr('history.clear_dialog_title')),
      content: Text(context.tr('history.clear_dialog_body')),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(context.tr('common.cancel')),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          style: FilledButton.styleFrom(
            backgroundColor: scheme.error,
            foregroundColor: scheme.onError,
            minimumSize: const Size(64, 40),
          ),
          child: Text(context.tr('common.clear')),
        ),
      ],
    );
  }
}

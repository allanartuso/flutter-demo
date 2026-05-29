import 'package:flutter/material.dart';
import 'package:flutter_application_1/shared/ui/common/const.dart';
import 'package:flutter_application_1/l10n/app_localizations.dart';

class ConfirmationDialog extends StatelessWidget {
  final double borderRadius = BORDER_RADIUS;
  final String title;
  final String message;
  final bool showCancelButton;

  const ConfirmationDialog({
    super.key,
    required this.title,
    required this.message,
    this.showCancelButton = true,
  });

  @override
  Widget build(BuildContext context) {
    final i18n = AppLocalizations.of(context)!;

    return AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        if (showCancelButton)
          TextButton(
            child: Text(i18n.common_button_cancel),
            onPressed: () {
              Navigator.of(context).pop(false);
            },
          ),
        TextButton(
          child: Text(i18n.common_button_ok),
          onPressed: () {
            Navigator.of(context).pop(true);
          },
        ),
      ],
    );
  }
}

Future<T?> showConfirmationDialog<T>({
  required BuildContext context,
  required String title,
  required String message,
  bool showCancelButton = true,
}) async {
  final T? selected = await showDialog<T>(
    context: context,
    barrierDismissible: true,
    useRootNavigator: true,
    builder: (BuildContext context) {
      return ConfirmationDialog(title: title, message: message);
    },
  );

  if (selected == null) return null;

  return selected;
}

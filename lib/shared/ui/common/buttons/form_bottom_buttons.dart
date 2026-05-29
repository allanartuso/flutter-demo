import 'package:flutter/material.dart';
import 'package:flutter_application_1/l10n/app_localizations.dart';
import 'package:flutter_application_1/shared/ui/common/buttons/bottom_bar_button.dart';
import 'package:flutter_application_1/shared/ui/common/const.dart';

List<DemoBottomButton> formBottomButtons<T>(
  BuildContext context, {
  required void Function(T) onSave,
  required void Function() showErrors,
  required void Function() onCancel,
  required T? formValue,
  required bool formIsValid,
}) {
  final i18n = AppLocalizations.of(context)!;
  final theme = Theme.of(context);

  return [
    DemoBottomButton(
      icon: Icons.cancel,
      label: i18n.common_button_cancel,
      onPressed: onCancel,
      borderRadius: BorderRadius.only(topRight: Radius.circular(BORDER_RADIUS)),
    ),
    DemoBottomButton(
      icon: Icons.add,
      label: i18n.common_button_save,
      onPressed: () {
        if (formValue != null && formIsValid) {
          onSave(formValue);
        } else {
          showErrors();
        }
      },
      backgroundColor: Colors.transparent,
      textColor: theme.colorScheme.onSecondary,
    )
  ];
}

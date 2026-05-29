import 'package:form_builder_validators/localization/l10n.dart';

bool isRequiredControl<T>(final String? Function(T?)? validator) {
  // It works only if the required is the first validator (or the first validator failing)
  if ((validator != null &&
      validator(null) == FormBuilderLocalizations.current.requiredErrorText)) {
    return true;
  }

  return false;
}

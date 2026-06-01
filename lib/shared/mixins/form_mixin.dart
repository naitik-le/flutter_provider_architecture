import 'package:flutter/material.dart';

/// Mixin providing common form utilities for StatefulWidgets.
///
/// Usage: Wrap the `Form` widget in a `ValueListenableBuilder<bool>` listening
/// to [autoValidateNotifier] to reactively toggle `autovalidateMode`.
///
/// ```dart
/// ValueListenableBuilder<bool>(
///   valueListenable: autoValidateNotifier,
///   builder: (context, autoValidate, _) {
///     return Form(
///       key: formKey,
///       autovalidateMode: autoValidate
///           ? AutovalidateMode.onUserInteraction
///           : AutovalidateMode.disabled,
///       child: ...
///     );
///   },
/// );
/// ```
mixin FormMixin<T extends StatefulWidget> on State<T> {
  /// Global key for the form.
  final formKey = GlobalKey<FormState>();

  /// Notifier that toggles auto-validation mode reactively.
  final ValueNotifier<bool> autoValidateNotifier = ValueNotifier<bool>(false);

  /// Validate active form inputs.
  bool validateForm() {
    if (formKey.currentState?.validate() ?? false) {
      return true;
    }
    autoValidateNotifier.value = true;
    return false;
  }

  /// Reset form state.
  void resetForm() {
    formKey.currentState?.reset();
    autoValidateNotifier.value = false;
  }

  @override
  void dispose() {
    autoValidateNotifier.dispose();
    super.dispose();
  }
}

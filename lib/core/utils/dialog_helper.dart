import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/widgets/dialogs/confirmation_dialog.dart';
import 'package:flutter_provider_architecture/widgets/dialogs/error_dialog.dart';
import 'package:flutter_provider_architecture/widgets/dialogs/input_dialog.dart';
import 'package:flutter_provider_architecture/widgets/dialogs/success_dialog.dart';

/// Helper class to display gorgeous custom dialogs easily.
class DialogHelper {
  DialogHelper._();

  /// Displays a confirmation dialog.
  static Future<bool?> showConfirmation({
    required BuildContext context,
    required String title,
    required String message,
    String? confirmText,
    String? cancelText,
  }) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => ConfirmationDialog(
        title: title,
        message: message,
        confirmText: confirmText,
        cancelText: cancelText,
      ),
    );
  }

  /// Displays a success notification dialog.
  static Future<void> showSuccess({
    required BuildContext context,
    required String title,
    required String message,
    String? buttonText,
  }) {
    return showDialog<void>(
      context: context,
      builder: (context) => SuccessDialog(
        title: title,
        message: message,
        buttonText: buttonText,
      ),
    );
  }

  /// Displays an error alert dialog.
  static Future<void> showError({
    required BuildContext context,
    required String title,
    required String message,
    String? buttonText,
  }) {
    return showDialog<void>(
      context: context,
      builder: (context) => ErrorDialog(
        title: title,
        message: message,
        buttonText: buttonText,
      ),
    );
  }

  /// Displays an input collection dialog.
  static Future<String?> showInput({
    required BuildContext context,
    required String title,
    required String hintText,
    String? message,
    String? confirmText,
    String? cancelText,
  }) {
    return showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (context) => InputDialog(
        title: title,
        message: message,
        hintText: hintText,
        confirmText: confirmText,
        cancelText: cancelText,
      ),
    );
  }
}

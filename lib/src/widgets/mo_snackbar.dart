import 'package:flutter/material.dart';

import 'mo_toast.dart';

class MoSnackbar {
  static void show(
    BuildContext context, {
    required String message,
    String? title,
    IconData? icon,
    bool isError = false,
    MoToastPosition position = MoToastPosition.bottom,
    Duration duration = const Duration(seconds: 4),
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    MoToast.show(
      context,
      title: title,
      message: message,
      position: position,
      icon: icon,
      isError: isError,
      duration: duration,
      actionLabel: actionLabel,
      onAction: onAction,
    );
  }
}

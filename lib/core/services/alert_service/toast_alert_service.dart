import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

import '../../design_system/tokens/app_motion.dart';
import 'base_alert_service.dart';

/// [BaseAlertService] backed by `toastification`. Needs a
/// `ToastificationWrapper` above `MaterialApp` (see `app.dart`).
/// Colours come from toastification's built-in type styles until the design
/// system defines alert colours.
class ToastAlertService implements BaseAlertService {
  @override
  void showAlert(String message, {String? title}) =>
      _show(message: message, title: title, type: ToastificationType.info);

  @override
  void showErrorMessage(
    String message, {
    Duration? duration,
    DismissDirection? dismissDirection,
  }) => _show(
    message: message,
    type: ToastificationType.error,
    duration: duration,
  );

  @override
  void showSuccessMessage(
    String message, {
    Duration? duration,
    DismissDirection? dismissDirection,
  }) => _show(
    message: message,
    type: ToastificationType.success,
    duration: duration,
  );

  void _show({
    required String message,
    required ToastificationType type,
    String? title,
    Duration? duration,
  }) {
    toastification.dismissAll();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      toastification.show(
        type: type,
        style: ToastificationStyle.minimal,
        showIcon: false,
        autoCloseDuration: duration ?? AppMotion.toastDuration,
        title: Text(
          title ?? message,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
        description: title == null ? null : Text(message),
      );
    });
  }
}

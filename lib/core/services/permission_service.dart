import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import '../localization/app_l10n.dart';
import 'navigation_service/navigation_service.dart';

/// Runtime permissions. On denial, offers to open the app settings.
/// Native setup (Info.plist strings, Podfile/SPM macros, AndroidManifest
/// entries) must be added per permission — see the permission_handler README.
class PermissionService {
  PermissionService(this._navigationService);

  final BaseNavigationService _navigationService;

  /// Requests [permission]; returns true if granted (or limited).
  Future<bool> request(
    Permission permission, {
    String? title,
    String? message,
  }) async {
    final status = await permission.request();
    if (status.isGranted || status.isLimited) return true;
    await showOpenSettingsDialog(title: title, message: message);
    return false;
  }

  /// Requests all [permissions]; returns true only if every one is granted.
  Future<bool> requestMultiple(
    List<Permission> permissions, {
    String? title,
    String? message,
  }) async {
    final statuses = await permissions.request();
    final allGranted = statuses.values.every((s) => s.isGranted || s.isLimited);
    if (allGranted) return true;
    await showOpenSettingsDialog(title: title, message: message);
    return false;
  }

  Future<bool> isGranted(Permission permission) async {
    final status = await permission.status;
    return status.isGranted || status.isLimited;
  }

  Future<PermissionStatus> getStatus(Permission permission) =>
      permission.status;

  Future<void> showOpenSettingsDialog({String? title, String? message}) async {
    final context = _navigationService.navigatorStateKey.currentContext;
    if (context == null) return;
    final l10n = appL10n;

    final openSettings = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title ?? l10n.kPermissionRequired),
        content: Text(message ?? l10n.kPermissionRequiredDescription),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.kCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.kOpenSettings),
          ),
        ],
      ),
    );
    if (openSettings ?? false) await openAppSettings();
  }
}

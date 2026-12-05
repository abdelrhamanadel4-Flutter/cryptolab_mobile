import 'package:flutter/material.dart';

import '../theming/app_color.dart';

enum SnackType { info, success, error, warning }

class AppSnack {
  AppSnack._();

  static void show(
    BuildContext context,
    String message, {
    SnackType type = SnackType.info,
  }) {
    final color = switch (type) {
      SnackType.success => context.successColor,
      SnackType.error => context.dangerColor,
      SnackType.warning => context.warningColor,
      SnackType.info => context.primaryColor,
    };
    final icon = switch (type) {
      SnackType.success => Icons.check_circle_rounded,
      SnackType.error => Icons.error_rounded,
      SnackType.warning => Icons.warning_amber_rounded,
      SnackType.info => Icons.info_rounded,
    };

    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(icon, color: color, size: 18),
              const SizedBox(width: 10),
              Expanded(child: Text(message)),
            ],
          ),
          duration: const Duration(seconds: 3),
        ),
      );
  }
}

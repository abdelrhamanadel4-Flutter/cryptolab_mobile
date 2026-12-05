import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../helpers/formatters.dart';
import '../theming/app_color.dart';

class AppAvatar extends StatelessWidget {
  final String? name;
  final String? photoUrl;
  final double size;

  const AppAvatar({super.key, this.name, this.photoUrl, this.size = 44});

  @override
  Widget build(BuildContext context) {
    final initials = AppFormatters.initials(name ?? '?');
    final fallback = Container(
      width: size.w,
      height: size.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [context.primaryColor, context.accentColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        shape: BoxShape.circle,
      ),
      child: Text(
        initials,
        style: TextStyle(
          fontSize: (size * .36).sp,
          fontWeight: FontWeight.w800,
          color: context.isDarkMode ? const Color(0xFF0B1220) : Colors.white,
        ),
      ),
    );

    if (photoUrl == null || photoUrl!.trim().isEmpty) return fallback;

    return ClipOval(
      child: Image.network(
        photoUrl!,
        width: size.w,
        height: size.w,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => fallback,
      ),
    );
  }
}

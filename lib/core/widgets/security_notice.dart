import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theming/app_color.dart';

enum NoticeTone { info, success, warning, danger }

class SecurityNotice extends StatelessWidget {
  final String message;
  final String? title;
  final NoticeTone tone;
  final IconData? icon;

  const SecurityNotice({
    super.key,
    required this.message,
    this.title, 
    this.tone = NoticeTone.info,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final (color, soft, defaultIcon) = switch (tone) {
      NoticeTone.info => (context.infoColor, context.infoSoft, Icons.info_rounded),
      NoticeTone.success => (
        context.successColor,
        context.successSoft,
        Icons.verified_rounded,
      ),
      NoticeTone.warning => (
        context.warningColor,
        context.warningSoft,
        Icons.warning_amber_rounded,
      ),
      NoticeTone.danger => (
        context.dangerColor,
        context.dangerSoft,
        Icons.shield_rounded,
      ),
    };

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: soft.withValues(alpha: context.isDarkMode ? .5 : .7),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: color.withValues(alpha: .35)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon ?? defaultIcon, color: color, size: 19.sp),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null) ...[
                  Text(
                    title!,
                    style: TextStyle(
                      fontSize: 12.5.sp,
                      fontWeight: FontWeight.w800,
                      color: color,
                    ),
                  ),
                  SizedBox(height: 3.h),
                ],
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 12.sp,
                    height: 1.5,
                    color: context.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

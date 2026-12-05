import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../helpers/app_snackbar.dart';
import '../theming/app_color.dart';

class MonoBlock extends StatelessWidget {
  final String value;
  final String? title;
  final String? copyLabel;
  final bool copyable;
  final int maxLines;

  const MonoBlock({
    super.key,
    required this.value,
    this.title,
    this.copyLabel,
    this.copyable = true,
    this.maxLines = 6,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Text(
            title!,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w700,
              letterSpacing: .4,
              color: context.textSecondary,
            ),
          ),
          SizedBox(height: 6.h),
        ],
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: context.codeBackground,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: context.borderColor),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SelectableText(
                  value,
                  maxLines: maxLines,
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 12.5.sp,
                    height: 1.55,
                    color: context.codeText,
                  ),
                ),
              ),
              if (copyable) ...[
                SizedBox(width: 8.w),
                InkWell(
                  onTap: () async {
                    await Clipboard.setData(ClipboardData(text: value));
                    if (context.mounted) {
                      AppSnack.show(
                        context,
                        copyLabel ?? 'Copied to clipboard',
                        type: SnackType.success,
                      );
                    }
                  },
                  borderRadius: BorderRadius.circular(8.r),
                  child: Padding(
                    padding: EdgeInsets.all(4.w),
                    child: Icon(
                      Icons.copy_rounded,
                      size: 16.sp,
                      color: context.codeText.withValues(alpha: .8),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

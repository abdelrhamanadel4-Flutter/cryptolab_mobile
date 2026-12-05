import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../l10n/app_localizations.dart';
import '../helpers/error_localizer.dart';
import '../networking/api_error_model.dart';
import '../networking/request_state.dart';
import '../theming/app_color.dart';
import 'primary_button.dart';
import 'shimmer_box.dart';

class LoadingView extends StatelessWidget {
  final String? label;
  final bool compact;

  const LoadingView({super.key, this.label, this.compact = false});

  @override
  Widget build(BuildContext context) {
    if (compact) {
      return Center(
        child: SizedBox(
          width: 24.w,
          height: 24.w,
          child: CircularProgressIndicator(
            strokeWidth: 2.4,
            color: context.primaryColor,
          ),
        ),
      );
    }
    return Column(
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: TextStyle(fontSize: 12.sp, color: context.textSecondary),
          ),
          SizedBox(height: 14.h),
        ],
        const ShimmerCardList(count: 3),
      ],
    );
  }
}

class EmptyStateView extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;

  const EmptyStateView({
    super.key,
    this.icon = Icons.inbox_rounded,
    required this.title,
    this.message,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 28.h, horizontal: 16.w),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64.w,
              height: 64.w,
              decoration: BoxDecoration(
                color: context.primarySoftColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: context.primaryColor, size: 28.sp),
            ),
            SizedBox(height: 16.h),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w800,
                color: context.textPrimary,
              ),
            ),
            if (message != null) ...[
              SizedBox(height: 6.h),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13.sp,
                  height: 1.55,
                  color: context.textSecondary,
                ),
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              SizedBox(height: 20.h),
              SizedBox(
                width: 220.w,
                child: PrimaryButton(label: actionLabel!, onPressed: onAction),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class ErrorStateView extends StatelessWidget {
  final ApiErrorModel error;
  final VoidCallback? onRetry;
  final bool compact;

  const ErrorStateView({
    super.key,
    required this.error,
    this.onRetry,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final message = localizedError(context, error);
    if (compact) {
      return Container(
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          color: context.dangerSoft,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: context.dangerColor.withValues(alpha: .3)),
        ),
        child: Row(
          children: [
            Icon(Icons.error_outline_rounded, color: context.dangerColor),
            SizedBox(width: 10.w),
            Expanded(
              child: Text(
                message,
                style: TextStyle(
                  fontSize: 12.5.sp,
                  height: 1.45,
                  color: context.textPrimary,
                ),
              ),
            ),
            if (onRetry != null)
              TextButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 26.h, horizontal: 12.w),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64.w,
              height: 64.w,
              decoration: BoxDecoration(
                color: context.dangerSoft,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.wifi_off_rounded,
                color: context.dangerColor,
                size: 28.sp,
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.5.sp,
                height: 1.5,
                color: context.textSecondary,
              ),
            ),
            if (onRetry != null) ...[
              SizedBox(height: 18.h),
              SizedBox(
                width: 180.w,
                child: PrimaryButton(
                  label: AppLocalizations.of(context)!.retry,
                  onPressed: onRetry,
                  icon: Icons.refresh_rounded,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A small helper that renders a [RequestState] with consistent states.
class RequestStateView<T> extends StatelessWidget {
  final RequestState<T> state;
  final Widget Function(T data) builder;
  final VoidCallback onRetry;
  final bool Function(T data)? isEmpty;
  final Widget? emptyView;

  const RequestStateView({
    super.key,
    required this.state,
    required this.builder,
    required this.onRetry,
    this.isEmpty,
    this.emptyView,
  });

  @override
  Widget build(BuildContext context) {
    return state.when(
      initial: () => const LoadingView(),
      loading: () => const LoadingView(),
      empty: () =>
          emptyView ??
          const EmptyStateView(title: 'Nothing here yet', icon: Icons.inbox),
      error: (error) => ErrorStateView(error: error, onRetry: onRetry),
      success: (data) {
        if (isEmpty?.call(data) ?? false) {
          return emptyView ??
              const EmptyStateView(
                title: 'Nothing here yet',
                icon: Icons.inbox,
              );
        }
        return builder(data);
      },
    );
  }
}

import 'package:flutter/material.dart';

extension NavigationExtension on BuildContext {
  Future<dynamic> pushNamed(String routeName, {Object? arguments}) =>
      Navigator.pushNamed(this, routeName, arguments: arguments);

  Future<dynamic> pushReplacementNamed(String routeName, {Object? arguments}) =>
      Navigator.pushReplacementNamed(this, routeName, arguments: arguments);

  Future<dynamic> pushAndRemoveUntil(String routeName, {Object? arguments}) =>
      Navigator.pushNamedAndRemoveUntil(
        this,
        routeName,
        (route) => false,
        arguments: arguments,
      );

  void popRoute([Object? result]) => Navigator.pop(this, result);
}

extension StringExtension on String? {
  bool isNullOrEmpty() => this == null || this!.trim().isEmpty;

  String orEmpty() => this ?? '';
}

extension ContextSize on BuildContext {
  bool get isTablet => MediaQuery.sizeOf(this).width >= 700;
  double get pagePadding => isTablet ? 32 : 20;
}

extension ThemeTextStyle on BuildContext {
  TextStyle get titleText => Theme.of(this).textTheme.titleLarge!;
  TextStyle get bodyText => Theme.of(this).textTheme.bodyMedium!;
}

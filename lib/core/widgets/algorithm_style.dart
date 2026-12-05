import 'package:flutter/material.dart';

import '../theming/app_color.dart';

class AlgorithmStyle {
  final IconData icon;
  final Color light;
  final Color dark;

  const AlgorithmStyle(this.icon, this.light, this.dark);

  Color color(BuildContext context) =>
      context.isDarkMode ? dark : light;

  static AlgorithmStyle of(String id) {
    switch (id.toLowerCase()) {
      case 'md5':
        return const AlgorithmStyle(
          Icons.fingerprint_rounded,
          Color(0xFFB45309),
          Color(0xFFFBBF24),
        );
      case 's-des':
      case 'sdes':
      case 's_des':
        return const AlgorithmStyle(
          Icons.lock_rounded,
          Color(0xFF0E7490),
          Color(0xFF22D3EE),
        );
      case 'rsa':
        return const AlgorithmStyle(
          Icons.vpn_key_rounded,
          Color(0xFF4338CA),
          Color(0xFF818CF8),
        );
      case 'diffie-hellman':
      case 'dh':
        return const AlgorithmStyle(
          Icons.swap_horiz_rounded,
          Color(0xFF047857),
          Color(0xFF34D399),
        );
      default:
        return const AlgorithmStyle(
          Icons.science_rounded,
          Color(0xFF475569),
          Color(0xFF94A3B8),
        );
    }
  }
}

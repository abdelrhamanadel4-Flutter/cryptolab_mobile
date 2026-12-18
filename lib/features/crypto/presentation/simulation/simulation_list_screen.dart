import 'package:flutter/material.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/theming/app_color.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_scaffold.dart';

class SimulationListScreen extends StatelessWidget {
  const SimulationListScreen({super.key});

  static const _algorithms = <(String, IconData)>[
    ('md5', Icons.fingerprint_rounded),
    ('s-des', Icons.lock_rounded),
    ('des', Icons.lock_outline_rounded),
    ('vigenere', Icons.text_fields_rounded),
    ('rsa', Icons.vpn_key_rounded),
    ('diffie-hellman', Icons.swap_horiz_rounded),
    ('sha-1', Icons.tag_rounded),
    ('dss', Icons.draw_rounded),
  ];

  @override
  Widget build(BuildContext context) => AppScaffold(
    appBar: const AppTopBar(title: 'Simulations'),
    body: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Explore backend-provided steps for each cryptography algorithm.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          AppCard(
            onTap: () => Navigator.pushNamed(context, Routes.simulationCompare),
            child: Row(
              children: [
                Icon(Icons.compare_arrows_rounded, color: context.primaryColor),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Compare algorithms',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                const Icon(Icons.chevron_right),
              ],
            ),
          ),
          const SizedBox(height: 10),
          AppCard(
            onTap: () => Navigator.pushNamed(context, Routes.attackLab),
            child: Row(
              children: [
                Icon(Icons.shield_outlined, color: context.warningColor),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'S-DES attack lab',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                const Icon(Icons.chevron_right),
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (final entry in _algorithms) ...[
            AppCard(
              onTap: () => Navigator.pushNamed(
                context,
                Routes.simulationDetails,
                arguments: entry.$1,
              ),
              child: Row(
                children: [
                  Icon(entry.$2, color: context.primaryColor),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _name(entry.$1),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  AppBadge(label: 'Available', color: context.successColor),
                  const SizedBox(width: 8),
                  const Icon(Icons.chevron_right),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    ),
  );

  static String _name(String id) => switch (id) {
    'md5' => 'MD5',
    's-des' => 'S-DES',
    'des' => 'DES',
    'vigenere' => 'Vigenere',
    'sha-1' => 'SHA-1',
    'dss' => 'DSS',
    'rsa' => 'RSA',
    _ => 'Diffie-Hellman',
  };
}

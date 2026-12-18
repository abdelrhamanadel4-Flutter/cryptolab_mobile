import 'package:flutter/material.dart';

import '../../../../core/theming/app_color.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/section_header.dart';

class _AlgorithmInfo {
  final String id;
  final String category;
  final String purpose;
  final String output;
  final String useCase;
  final String limitation;
  final IconData icon;

  const _AlgorithmInfo({
    required this.id,
    required this.category,
    required this.purpose,
    required this.output,
    required this.useCase,
    required this.limitation,
    required this.icon,
  });
}

class SimulationCompareScreen extends StatefulWidget {
  const SimulationCompareScreen({super.key});

  @override
  State<SimulationCompareScreen> createState() =>
      _SimulationCompareScreenState();
}

class _SimulationCompareScreenState extends State<SimulationCompareScreen> {
  static const _algorithms = <_AlgorithmInfo>[
    _AlgorithmInfo(
      id: 'md5',
      category: 'Hash function',
      purpose: 'Creates a fixed-length fingerprint from input data.',
      output: 'A 128-bit digest; it cannot be decrypted.',
      useCase: 'Teaching one-way hashing and integrity checks.',
      limitation: 'MD5 is collision-broken and unsuitable for security.',
      icon: Icons.fingerprint_rounded,
    ),
    _AlgorithmInfo(
      id: 's-des',
      category: 'Symmetric block cipher',
      purpose: 'Encrypts and decrypts data with the same secret key.',
      output: 'Ciphertext that can be reversed with the key.',
      useCase: 'Learning permutations, key schedules, and Feistel rounds.',
      limitation: 'Its 10-bit key is far too small for real protection.',
      icon: Icons.lock_rounded,
    ),
    _AlgorithmInfo(
      id: 'rsa',
      category: 'Asymmetric encryption',
      purpose: 'Uses a public key and a matching private key.',
      output: 'Encrypted integer data in this educational simulator.',
      useCase: 'Learning public/private key operations.',
      limitation:
          'The simulator uses tiny values; real RSA needs vetted padding and key sizes.',
      icon: Icons.vpn_key_rounded,
    ),
    _AlgorithmInfo(
      id: 'diffie-hellman',
      category: 'Key exchange',
      purpose: 'Lets two parties derive the same shared secret.',
      output: 'A shared key; it does not encrypt messages by itself.',
      useCase: 'Learning how parties agree on a secret over a public channel.',
      limitation:
          'Without authentication, an attacker can perform a man-in-the-middle attack.',
      icon: Icons.swap_horiz_rounded,
    ),
    _AlgorithmInfo(
      id: 'des',
      category: 'Symmetric block cipher',
      purpose: 'Encrypts 64-bit blocks with a shared key.',
      output: 'Ciphertext; CBC mode also uses an IV.',
      useCase: 'Studying the 16-round Feistel structure and round keys.',
      limitation: 'Its effective key is only 56 bits, so DES is obsolete.',
      icon: Icons.lock_outline_rounded,
    ),
    _AlgorithmInfo(
      id: 'vigenere',
      category: 'Classical substitution cipher',
      purpose: 'Shifts English letters using a repeating English-letter key.',
      output:
          'Ciphertext; punctuation and non-English characters stay unchanged.',
      useCase: 'Learning key-based letter shifts and repeated key alignment.',
      limitation: 'It is a classical cipher and is not secure for real data.',
      icon: Icons.text_fields_rounded,
    ),
    _AlgorithmInfo(
      id: 'sha-1',
      category: 'Hash function',
      purpose: 'Maps input data to a fixed 160-bit digest.',
      output: 'A 40-character hexadecimal digest; it cannot be decrypted.',
      useCase: 'Learning hashing and compatibility with old systems.',
      limitation:
          'Known collision attacks make it unsuitable for new security use.',
      icon: Icons.fingerprint_rounded,
    ),
    _AlgorithmInfo(
      id: 'dss',
      category: 'Digital signature',
      purpose: 'Signs with a private key and verifies with the public key.',
      output: 'A signature and a valid/invalid verification result.',
      useCase: 'Checking message origin and integrity.',
      limitation:
          'It does not encrypt or hide the message; demo parameters are tiny.',
      icon: Icons.draw_outlined,
    ),
    _AlgorithmInfo(
      id: 'pipeline',
      category: 'Combined workflow',
      purpose: 'Passes each algorithm stage output into the next stage.',
      output: 'A final result plus inspectable intermediate stage outputs.',
      useCase:
          'Demonstrating workflows such as DES encryption followed by hashing.',
      limitation: 'Each stage must use compatible inputs, keys, and encodings.',
      icon: Icons.account_tree_outlined,
    ),
  ];

  String _first = 's-des';
  String _second = 'rsa';

  _AlgorithmInfo get _left =>
      _algorithms.firstWhere((algorithm) => algorithm.id == _first);
  _AlgorithmInfo get _right =>
      _algorithms.firstWhere((algorithm) => algorithm.id == _second);

  @override
  Widget build(BuildContext context) => AppScaffold(
    appBar: const AppTopBar(title: 'Compare algorithms'),
    body: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Choose two algorithms to compare their purpose, output, and limitations.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          _selector('First algorithm', _first, (value) {
            if (value == null) return;
            setState(() {
              _first = value;
              if (_first == _second) {
                _second = _algorithms.firstWhere((item) => item.id != value).id;
              }
            });
          }),
          const SizedBox(height: 10),
          _selector('Second algorithm', _second, (value) {
            if (value == null) return;
            setState(() {
              _second = value;
              if (_first == _second) {
                _first = _algorithms.firstWhere((item) => item.id != value).id;
              }
            });
          }),
          const SizedBox(height: 18),
          const SectionHeader(title: 'Comparison'),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            child: Column(
              key: ValueKey('$_first-$_second'),
              children: [
                _comparisonCard(context, _left),
                const SizedBox(height: 10),
                _comparisonCard(context, _right),
              ],
            ),
          ),
        ],
      ),
    ),
  );

  Widget _selector(
    String label,
    String value,
    ValueChanged<String?> onChanged,
  ) => DropdownButtonFormField<String>(
    initialValue: value,
    decoration: InputDecoration(labelText: label),
    items: [
      for (final algorithm in _algorithms)
        DropdownMenuItem(value: algorithm.id, child: Text(_name(algorithm.id))),
    ],
    onChanged: onChanged,
  );

  Widget _comparisonCard(BuildContext context, _AlgorithmInfo algorithm) =>
      AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(algorithm.icon, color: context.primaryColor),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    _name(algorithm.id),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _comparisonRow(context, 'Category', algorithm.category),
            _comparisonRow(context, 'Purpose', algorithm.purpose),
            _comparisonRow(context, 'Output', algorithm.output),
            _comparisonRow(context, 'Useful for', algorithm.useCase),
            _comparisonRow(context, 'Limitation', algorithm.limitation),
          ],
        ),
      );

  Widget _comparisonRow(BuildContext context, String label, String value) =>
      Padding(
        padding: const EdgeInsets.only(top: 9),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: context.textSecondary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(value, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      );

  static String _name(String id) => switch (id) {
    'md5' => 'MD5',
    's-des' => 'S-DES',
    'rsa' => 'RSA',
    'diffie-hellman' => 'Diffie-Hellman',
    'des' => 'DES',
    'vigenere' => 'Vigenere',
    'sha-1' => 'SHA-1',
    'dss' => 'DSS / DSA',
    _ => 'Pipeline',
  };
}

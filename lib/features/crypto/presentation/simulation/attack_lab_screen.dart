import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/crypto/sdes_cipher.dart';
import '../../../../core/theming/app_color.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/section_header.dart';

class AttackLabScreen extends StatefulWidget {
  const AttackLabScreen({super.key});

  @override
  State<AttackLabScreen> createState() => _AttackLabScreenState();
}

class _AttackLabScreenState extends State<AttackLabScreen> {
  static const _keyspace = 1 << 10;
  static const _batchSize = 32;
  final _formKey = GlobalKey<FormState>();
  final _messageController = TextEditingController(text: 'MEET AT NOON');
  final _keyController = TextEditingController(text: '1010000010');

  int _attempts = 0;
  int _currentCandidate = 0;
  List<int> _targetCiphertext = const [];
  List<int> _matchingKeys = const [];
  bool _running = false;

  @override
  void dispose() {
    _messageController.dispose();
    _keyController.dispose();
    super.dispose();
  }

  Future<void> _runAttack() async {
    if (!_formKey.currentState!.validate() || _running) return;
    final plaintext = utf8.encode(_messageController.text);
    final secretKey = SdesCipher.keyValue(_keyController.text);
    final ciphertext = plaintext
        .map((byte) => SdesCipher.encryptBlock(byte, secretKey))
        .toList(growable: false);
    final matches = <int>[];

    setState(() {
      _attempts = 0;
      _currentCandidate = 0;
      _targetCiphertext = ciphertext;
      _matchingKeys = const [];
      _running = true;
    });

    for (var start = 0; start < _keyspace; start += _batchSize) {
      final end = (start + _batchSize).clamp(0, _keyspace);
      for (var candidate = start; candidate < end; candidate++) {
        final candidateCiphertext = plaintext
            .map((byte) => SdesCipher.encryptBlock(byte, candidate))
            .toList(growable: false);
        if (_sameBytes(candidateCiphertext, ciphertext)) matches.add(candidate);
      }
      if (!mounted) return;
      setState(() {
        _attempts = end;
        _currentCandidate = end == _keyspace ? end - 1 : end;
      });
      await Future<void>.delayed(const Duration(milliseconds: 18));
    }

    if (!mounted) return;
    setState(() {
      _matchingKeys = matches;
      _running = false;
    });
  }

  bool _sameBytes(List<int> first, List<int> second) {
    if (first.length != second.length) return false;
    for (var index = 0; index < first.length; index++) {
      if (first[index] != second[index]) return false;
    }
    return true;
  }

  String _hex(List<int> bytes) => bytes
      .map((byte) => byte.toRadixString(16).padLeft(2, '0').toUpperCase())
      .join(' ');

  String _binaryKey(int value) => SdesCipher.formatKey(value);

  @override
  Widget build(BuildContext context) => AppScaffold(
    appBar: const AppTopBar(title: 'S-DES attack lab'),
    body: Form(
      key: _formKey,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppCard(
              color: context.warningSoft,
              child: const Text(
                'Educational known-plaintext attack. This runs locally on this device and does not contact the backend.',
              ),
            ),
            const SizedBox(height: 18),
            const SectionHeader(title: 'Create a challenge'),
            TextFormField(
              controller: _messageController,
              maxLength: 32,
              decoration: const InputDecoration(
                labelText: 'Known plaintext (4–32 characters)',
                helperText:
                    'The attacker knows this message and its ciphertext.',
              ),
              validator: (value) {
                final length = utf8.encode(value?.trim() ?? '').length;
                if (length < 4) return 'Enter at least 4 UTF-8 bytes.';
                if (length > 32) return 'Use at most 32 UTF-8 bytes.';
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _keyController,
              maxLength: 10,
              obscureText: true,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp('[01]')),
              ],
              decoration: const InputDecoration(
                labelText: 'Challenge key (10 bits)',
                helperText: 'Used only to generate the local challenge.',
              ),
              validator: (value) =>
                  value == null || !RegExp(r'^[01]{10}$').hasMatch(value)
                  ? 'Enter exactly 10 binary digits.'
                  : null,
            ),
            const SizedBox(height: 8),
            PrimaryButton(
              label: _running ? 'Searching key space…' : 'Encrypt and attack',
              icon: Icons.search_rounded,
              isLoading: _running,
              onPressed: _running ? null : _runAttack,
            ),
            if (_targetCiphertext.isNotEmpty) ...[
              const SizedBox(height: 22),
              const SectionHeader(title: 'Brute-force search'),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Known ciphertext',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 6),
                    SelectableText(
                      _hex(_targetCiphertext),
                      style: const TextStyle(fontFamily: 'monospace'),
                    ),
                    const SizedBox(height: 18),
                    LinearProgressIndicator(value: _attempts / _keyspace),
                    const SizedBox(height: 8),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 180),
                      child: Text(
                        _running
                            ? 'Testing key ${_binaryKey(_currentCandidate)}  •  $_attempts / $_keyspace'
                            : 'Tested all $_keyspace possible 10-bit keys.',
                        key: ValueKey('$_attempts-$_running'),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    if (!_running && _matchingKeys.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      Text(
                        'Matching key${_matchingKeys.length == 1 ? '' : 's'}',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final key in _matchingKeys)
                            Chip(
                              avatar: const Icon(Icons.key_rounded, size: 18),
                              label: Text(_binaryKey(key)),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'The known message filters the candidates. A short message can leave more than one matching key.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    ),
  );
}

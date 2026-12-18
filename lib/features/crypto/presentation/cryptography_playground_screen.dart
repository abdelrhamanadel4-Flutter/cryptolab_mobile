import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di/injection.dart';
import '../../../core/helpers/error_localizer.dart';
import '../../../core/helpers/validators.dart';
import '../../../core/theming/app_color.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/custom_text_form_field.dart';
import '../../../core/widgets/mono_block.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/security_notice.dart';
import '../../../core/widgets/section_header.dart';
import '../../../features/crypto/domain/entities/crypto_result.dart';
import '../../../features/crypto/domain/entities/dh_simulation.dart';
import '../../../features/crypto/domain/entities/hash_result.dart';
import '../../../features/crypto/domain/use_cases/decrypt_use_case.dart';
import '../../../features/crypto/domain/use_cases/decrypt_text_use_case.dart';
import '../../../features/crypto/domain/use_cases/encrypt_use_case.dart';
import '../../../features/crypto/domain/use_cases/hash_text_use_case.dart';
import '../../../features/crypto/domain/use_cases/simulate_dh_use_case.dart';
import '../../../l10n/app_localizations.dart';
import 'cubit/crypto_playground_cubit.dart';
import 'cubit/crypto_playground_state.dart';

class CryptographyPlaygroundScreen extends StatelessWidget {
  final String? initialMessage;
  final String? initialKey;
  final String initialAlgorithm;
  final String initialOperation;
  final bool initialTextCiphertext;

  const CryptographyPlaygroundScreen({
    super.key,
    this.initialMessage,
    this.initialKey,
    this.initialAlgorithm = 'md5',
    this.initialOperation = 'encrypt',
    this.initialTextCiphertext = false,
  });

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => CryptoPlaygroundCubit(
      getIt<HashTextUseCase>(),
      getIt<EncryptUseCase>(),
      getIt<DecryptUseCase>(),
      getIt<DecryptTextUseCase>(),
      getIt<SimulateDhUseCase>(),
    ),
    child: _PlaygroundView(
      initialMessage: initialMessage,
      initialKey: initialKey,
      initialAlgorithm: initialAlgorithm,
      initialOperation: initialOperation,
      initialTextCiphertext: initialTextCiphertext,
    ),
  );
}

enum _Operation { encrypt, decrypt }

class _PlaygroundView extends StatefulWidget {
  final String? initialMessage;
  final String? initialKey;
  final String initialAlgorithm;
  final String initialOperation;
  final bool initialTextCiphertext;

  const _PlaygroundView({
    required this.initialMessage,
    required this.initialKey,
    required this.initialAlgorithm,
    required this.initialOperation,
    required this.initialTextCiphertext,
  });

  @override
  State<_PlaygroundView> createState() => _PlaygroundViewState();
}

class _PlaygroundViewState extends State<_PlaygroundView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _message;
  late final TextEditingController _key;
  final _prime = TextEditingController(text: '23');
  final _base = TextEditingController(text: '5');
  final _privateA = TextEditingController(text: '6');
  final _privateB = TextEditingController(text: '15');
  final _rsaP = TextEditingController(text: '53');
  final _rsaQ = TextEditingController(text: '59');
  final _rsaE = TextEditingController(text: '3');
  late String _algorithm;
  late _Operation _operation;
  late bool _textCiphertextMode;

  @override
  void initState() {
    super.initState();
    _message = TextEditingController(text: widget.initialMessage ?? '');
    _key = TextEditingController(
      text:
          widget.initialKey ??
          (widget.initialAlgorithm == 'vigenere' ? 'KEY' : ''),
    );
    _algorithm = widget.initialAlgorithm;
    _operation = widget.initialOperation == 'decrypt'
        ? _Operation.decrypt
        : _Operation.encrypt;
    _textCiphertextMode = widget.initialTextCiphertext;
  }

  @override
  void dispose() {
    _message.dispose();
    _key.dispose();
    _prime.dispose();
    _base.dispose();
    _privateA.dispose();
    _privateB.dispose();
    _rsaP.dispose();
    _rsaQ.dispose();
    _rsaE.dispose();
    super.dispose();
  }

  void _clearInputs() {
    _formKey.currentState?.reset();
    _message.clear();
    _key.clear();
    context.read<CryptoPlaygroundCubit>().clear();
  }

  void _reset() {
    _formKey.currentState?.reset();
    _message.clear();
    _key.clear();
    _prime.text = '23';
    _base.text = '5';
    _privateA.text = '6';
    _privateB.text = '15';
    _rsaP.text = '53';
    _rsaQ.text = '59';
    _rsaE.text = '3';
    setState(() {
      _algorithm = 'md5';
      _operation = _Operation.encrypt;
      _textCiphertextMode = false;
    });
    context.read<CryptoPlaygroundCubit>().clear();
  }

  int? _integer(String value) => int.tryParse(value.trim());

  String? _validateRsa() {
    final p = _integer(_rsaP.text);
    final q = _integer(_rsaQ.text);
    final e = _integer(_rsaE.text);
    if (p == null || q == null || e == null) return 'Enter valid RSA integers.';
    if (!AppValidators.isPrime(p) || !AppValidators.isPrime(q) || p == q) {
      return 'RSA p and q must be different prime numbers.';
    }
    final phi = (p - 1) * (q - 1);
    if (e <= 1 || e >= phi || _gcd(e, phi) != 1) {
      return 'RSA e must be between 1 and phi(n), and coprime to phi(n).';
    }
    return null;
  }

  int _gcd(int a, int b) => b == 0 ? a : _gcd(b, a % b);

  String? _validateInteger(String? value) {
    final parsed = int.tryParse(value?.trim() ?? '');
    if (parsed == null || parsed < 0) return 'Enter a non-negative integer.';
    return null;
  }

  String? _validateSdesCiphertext(String? value) {
    final ciphertext = value?.trim().replaceAll(RegExp(r'\s+'), '') ?? '';
    if (RegExp(r'^[01]{8}$').hasMatch(ciphertext)) return null;
    if (RegExp(r'^(?:[0-9a-fA-F]{2})+$').hasMatch(ciphertext)) return null;
    return 'Enter one 8-bit binary block or an even-length hexadecimal ciphertext.';
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final cubit = context.read<CryptoPlaygroundCubit>();
    if (_algorithm == 's-des' && _operation == _Operation.decrypt) {
      final ciphertext = _message.text.trim().replaceAll(RegExp(r'\s+'), '');
      if (_textCiphertextMode || !RegExp(r'^[01]{8}$').hasMatch(ciphertext)) {
        cubit.decryptText(message: ciphertext, key: _key.text.trim());
        return;
      }
    }
    if (_algorithm == 'md5') {
      cubit.hash(_message.text);
      return;
    }
    if (_algorithm == 'diffie-hellman') {
      cubit.simulateDh(
        prime: _integer(_prime.text)!,
        base: _integer(_base.text)!,
        privateA: _integer(_privateA.text)!,
        privateB: _integer(_privateB.text)!,
      );
      return;
    }
    final p = _algorithm == 'rsa' ? _integer(_rsaP.text) : null;
    final q = _algorithm == 'rsa' ? _integer(_rsaQ.text) : null;
    final e = _algorithm == 'rsa' ? _integer(_rsaE.text) : null;
    if (_algorithm == 'rsa' && _operation == _Operation.encrypt) {
      final rsaError = _validateRsa();
      if (rsaError != null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(rsaError)));
        return;
      }
    }
    if (_operation == _Operation.encrypt) {
      cubit.encrypt(
        algorithm: _algorithm,
        message: _message.text.trim(),
        key: _key.text.trim(),
        p: p,
        q: q,
        e: e,
      );
    } else {
      cubit.decrypt(
        algorithm: _algorithm,
        message: _message.text.trim(),
        key: _key.text.trim(),
        p: p,
        q: q,
        e: e,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppTopBar(title: l10n.playgroundTitle),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.playgroundSubtitle,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                initialValue: _algorithm,
                decoration: InputDecoration(labelText: l10n.selectAlgorithm),
                items: const [
                  DropdownMenuItem(value: 'md5', child: Text('MD5')),
                  DropdownMenuItem(value: 's-des', child: Text('S-DES')),
                  DropdownMenuItem(value: 'vigenere', child: Text('Vigenere')),
                  DropdownMenuItem(value: 'rsa', child: Text('RSA')),
                  DropdownMenuItem(
                    value: 'diffie-hellman',
                    child: Text('Diffie-Hellman'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _algorithm = value;
                      if (value == 'vigenere' && _key.text.isEmpty) {
                        _key.text = 'KEY';
                      }
                    });
                    context.read<CryptoPlaygroundCubit>().clear();
                  }
                },
              ),
              const SizedBox(height: 16),
              if (_algorithm == 's-des' ||
                  _algorithm == 'vigenere' ||
                  _algorithm == 'rsa') ...[
                SegmentedButton<_Operation>(
                  segments: [
                    ButtonSegment(
                      value: _Operation.encrypt,
                      label: Text(l10n.encrypt),
                    ),
                    ButtonSegment(
                      value: _Operation.decrypt,
                      label: Text(l10n.decrypt),
                    ),
                  ],
                  selected: {_operation},
                  onSelectionChanged: (selection) {
                    setState(() => _operation = selection.first);
                    context.read<CryptoPlaygroundCubit>().clear();
                  },
                ),
                const SizedBox(height: 16),
              ],
              if (_algorithm == 'diffie-hellman')
                _buildDhInputs(context, l10n)
              else
                _buildMessageInputs(context, l10n),
              const SizedBox(height: 16),
              _securityNotice(context),
              const SizedBox(height: 20),
              BlocBuilder<CryptoPlaygroundCubit, CryptoPlaygroundState>(
                builder: (context, state) => Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (state.error != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text(
                          localizedError(context, state.error!),
                          style: TextStyle(color: context.dangerColor),
                        ),
                      ),
                    PrimaryButton(
                      label: _actionLabel(l10n),
                      icon: _actionIcon,
                      isLoading: state.isLoading,
                      onPressed: state.isLoading ? null : _submit,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _clearInputs,
                      icon: const Icon(Icons.clear_all),
                      label: const Text('Clear'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _reset,
                      icon: const Icon(Icons.restart_alt),
                      label: Text(l10n.reset),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const _PlaygroundResult(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMessageInputs(BuildContext context, AppLocalizations l10n) {
    final isSdes = _algorithm == 's-des';
    final isVigenere = _algorithm == 'vigenere';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomTextFormField(
          controller: _message,
          label: isSdes
              ? (_operation == _Operation.encrypt
                    ? 'Plaintext (8-bit binary)'
                    : 'Ciphertext (8-bit binary or text hex)')
              : _algorithm == 'rsa'
              ? 'Message (integer)'
              : 'Message text',
          maxLines: 1,
          keyboardType: _algorithm == 'rsa'
              ? TextInputType.number
              : TextInputType.text,
          validator: (value) => isSdes
              ? _operation == _Operation.encrypt
                    ? AppValidators.binary(value, 8, l10n)
                    : _validateSdesCiphertext(value)
              : _algorithm == 'rsa'
              ? _validateInteger(value)
              : AppValidators.required(value, l10n),
        ),
        if (isSdes) ...[
          const SizedBox(height: 12),
          CustomTextFormField(
            controller: _key,
            label: 'S-DES key (10-bit binary)',
            validator: (value) => AppValidators.binary(value, 10, l10n),
          ),
        ],
        if (isVigenere) ...[
          const SizedBox(height: 12),
          CustomTextFormField(
            controller: _key,
            label: 'Vigenere key (English letters only)',
            validator: (value) =>
                value != null && RegExp(r'^[A-Za-z]+$').hasMatch(value.trim())
                ? null
                : 'Use English letters only, with no spaces or symbols.',
          ),
          const SizedBox(height: 6),
          const Text(
            'Only English letters are shifted. Spaces and other characters stay unchanged.',
          ),
        ],
        if (_algorithm == 'rsa') ...[
          if (_operation == _Operation.decrypt) ...[
            const SizedBox(height: 12),
            CustomTextFormField(
              controller: _key,
              label: 'Private exponent d',
              validator: _validateInteger,
            ),
          ],
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: CustomTextFormField(
                  controller: _rsaP,
                  label: 'Prime p',
                  validator: (value) => AppValidators.prime(value, l10n),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: CustomTextFormField(
                  controller: _rsaQ,
                  label: 'Prime q',
                  validator: (value) => AppValidators.prime(value, l10n),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          CustomTextFormField(
            controller: _rsaE,
            label: 'Public exponent e',
            validator: _validateInteger,
          ),
          const SizedBox(height: 6),
          Text(
            'RSA encrypt sends p, q, and e to the backend. Use the returned private key exponent d for decryption.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ],
    );
  }

  Widget _buildDhInputs(BuildContext context, AppLocalizations l10n) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Row(
        children: [
          Expanded(
            child: CustomTextFormField(
              controller: _prime,
              label: 'Public prime p',
              validator: (value) => AppValidators.prime(value, l10n),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: CustomTextFormField(
              controller: _base,
              label: 'Public base g',
              validator: (value) =>
                  AppValidators.base(value, _integer(_prime.text) ?? 0, l10n),
            ),
          ),
        ],
      ),
      const SizedBox(height: 12),
      Row(
        children: [
          Expanded(
            child: CustomTextFormField(
              controller: _privateA,
              label: 'Alice private value a',
              validator: (value) => AppValidators.positiveInteger(value, l10n),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: CustomTextFormField(
              controller: _privateB,
              label: 'Bob private value b',
              validator: (value) => AppValidators.positiveInteger(value, l10n),
            ),
          ),
        ],
      ),
    ],
  );

  Widget _securityNotice(BuildContext context) {
    return switch (_algorithm) {
      'md5' => SecurityNotice(
        title: 'One-way hash',
        message: 'MD5 creates a digest. It cannot be decrypted.',
        tone: NoticeTone.warning,
      ),
      's-des' => SecurityNotice(
        title: 'Educational only',
        message:
            'S-DES uses an 8-bit block and a 10-bit key. It is not secure for real data.',
        tone: NoticeTone.danger,
      ),
      'vigenere' => const SecurityNotice(
        title: 'Classical cipher',
        message:
            'Vigenere is for learning letter shifts and is not secure for real data.',
        tone: NoticeTone.warning,
      ),
      'rsa' => SecurityNotice(
        title: 'Educational only',
        message:
            'Use only small demonstration values here. Production RSA requires standardized padding and secure key sizes.',
        tone: NoticeTone.warning,
      ),
      _ => SecurityNotice(
        title: 'Educational only',
        message:
            'Diffie-Hellman agrees on a secret; it does not encrypt a message or authenticate the peers.',
        tone: NoticeTone.info,
      ),
    };
  }

  String _actionLabel(AppLocalizations l10n) => switch (_algorithm) {
    'md5' => l10n.hash,
    'diffie-hellman' => l10n.simulate,
    _ => _operation == _Operation.encrypt ? l10n.encrypt : l10n.decrypt,
  };

  IconData get _actionIcon => switch (_algorithm) {
    'md5' => Icons.tag,
    'diffie-hellman' => Icons.swap_horiz,
    _ =>
      _operation == _Operation.encrypt ? Icons.lock_outline : Icons.lock_open,
  };
}

class _PlaygroundResult extends StatelessWidget {
  const _PlaygroundResult();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<CryptoPlaygroundCubit>().state;
    if (state.resultType == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: l10n.output),
        AppCard(
          child: switch (state.resultType!) {
            PlaygroundResultType.hash => _HashOutput(result: state.hashResult!),
            PlaygroundResultType.crypto => _CryptoOutput(
              result: state.cryptoResult!,
            ),
            PlaygroundResultType.diffieHellman => _DhOutput(
              result: state.dhResult!,
            ),
          },
        ),
      ],
    );
  }
}

class _HashOutput extends StatelessWidget {
  final HashResult result;
  const _HashOutput({required this.result});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      MonoBlock(value: result.hash, title: 'MD5 digest'),
      const SizedBox(height: 8),
      Text('Digest length: ${result.hashLength} bits'),
    ],
  );
}

class _CryptoOutput extends StatelessWidget {
  final CryptoResult result;
  const _CryptoOutput({required this.result});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      MonoBlock(value: result.result, title: 'Backend result'),
      if (result.publicKey != null) ...[
        const SizedBox(height: 16),
        MonoBlock(
          value: JsonEncoder.withIndent('  ').convert(result.publicKey),
          title: 'Public key',
        ),
      ],
      if (result.privateKey != null) ...[
        const SizedBox(height: 16),
        MonoBlock(
          value: JsonEncoder.withIndent('  ').convert(result.privateKey),
          title: 'Private key',
        ),
      ],
    ],
  );
}

class _DhOutput extends StatelessWidget {
  final DhSimulation result;
  const _DhOutput({required this.result});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _value('Alice public value', result.publicA),
      _value('Bob public value', result.publicB),
      _value('Alice shared secret', result.sharedKeyA),
      _value('Bob shared secret', result.sharedKeyB),
      const SizedBox(height: 8),
      SecurityNotice(
        title: result.keysMatch
            ? 'Shared secrets match'
            : 'Shared secrets do not match',
        message: result.keysMatch
            ? 'The backend confirmed both parties derived the same value.'
            : 'The backend reported different shared values.',
        tone: result.keysMatch ? NoticeTone.success : NoticeTone.danger,
      ),
    ],
  );

  Widget _value(String title, int value) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: MonoBlock(value: value.toString(), title: title),
  );
}

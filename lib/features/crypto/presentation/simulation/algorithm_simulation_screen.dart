import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/helpers/error_localizer.dart';
import '../../../../core/helpers/validators.dart';
import '../../../../core/theming/app_color.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../../../../core/widgets/mono_block.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../features/crypto/domain/use_cases/simulate_algorithm_use_case.dart';
import '../../../../l10n/app_localizations.dart';
import 'cubit/dh_simulation_cubit.dart';
import 'cubit/dh_simulation_state.dart';

class AlgorithmSimulationScreen extends StatelessWidget {
  final String algorithmId;

  const AlgorithmSimulationScreen({super.key, required this.algorithmId});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => DhSimulationCubit(getIt<SimulateAlgorithmUseCase>()),
    child: _AlgorithmSimulationView(algorithmId: algorithmId),
  );
}

class _AlgorithmSimulationView extends StatefulWidget {
  final String algorithmId;

  const _AlgorithmSimulationView({required this.algorithmId});

  @override
  State<_AlgorithmSimulationView> createState() =>
      _AlgorithmSimulationViewState();
}

class _AlgorithmSimulationViewState extends State<_AlgorithmSimulationView> {
  final _formKey = GlobalKey<FormState>();
  final _message = TextEditingController(text: 'abc');
  final _key = TextEditingController(text: '1010000010');
  final _prime = TextEditingController(text: '23');
  final _base = TextEditingController(text: '5');
  final _privateA = TextEditingController(text: '6');
  final _privateB = TextEditingController(text: '15');
  final _rsaP = TextEditingController(text: '53');
  final _rsaQ = TextEditingController(text: '59');
  final _rsaE = TextEditingController(text: '3');

  String get _algorithm => widget.algorithmId.toLowerCase();
  bool get _isDh => _algorithm == 'diffie-hellman';
  bool get _isRsa => _algorithm == 'rsa';
  bool get _isSdes => _algorithm == 's-des';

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

  int _int(TextEditingController controller) =>
      int.parse(controller.text.trim());

  void _run() {
    if (!_formKey.currentState!.validate()) return;
    context.read<DhSimulationCubit>().run(
      algorithm: _algorithm,
      message: _isDh ? null : _message.text,
      key: _isSdes ? _key.text.trim() : null,
      prime: _isDh ? _int(_prime) : null,
      base: _isDh ? _int(_base) : null,
      privateA: _isDh ? _int(_privateA) : null,
      privateB: _isDh ? _int(_privateB) : null,
      p: _isRsa ? _int(_rsaP) : null,
      q: _isRsa ? _int(_rsaQ) : null,
      e: _isRsa ? _int(_rsaE) : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppTopBar(title: '${_name(_algorithm)} simulation'),
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'The calculation steps and values below are returned by the backend.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 18),
            if (_isDh) ..._dhFields(l10n),
            if (_isRsa) ..._rsaFields(l10n),
            if (_isSdes) ..._sdesFields(l10n),
            if (!_isDh) ...[
              CustomTextFormField(
                controller: _message,
                label: _isRsa ? 'Integer message' : 'Message',
                keyboardType: _isRsa
                    ? TextInputType.number
                    : TextInputType.text,
                validator: _isRsa
                    ? (value) => AppValidators.nonNegativeInteger(value, l10n)
                    : _isSdes
                    ? (value) => AppValidators.required(value, l10n)
                    : null,
                maxLines: _isRsa ? 1 : 3,
              ),
              const SizedBox(height: 14),
            ],
            BlocBuilder<DhSimulationCubit, DhSimulationState>(
              builder: (context, state) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (state.error != null) ...[
                    Text(
                      localizedError(context, state.error!),
                      style: TextStyle(color: context.dangerColor),
                    ),
                    const SizedBox(height: 10),
                  ],
                  PrimaryButton(
                    label: 'Run simulation',
                    icon: Icons.play_arrow_rounded,
                    isLoading: state.status == DhSimulationStatus.loading,
                    onPressed: state.status == DhSimulationStatus.loading
                        ? null
                        : _run,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const _SimulationStepsView(),
          ],
        ),
      ),
    );
  }

  List<Widget> _dhFields(AppLocalizations l10n) => [
    Row(
      children: [
        Expanded(
          child: CustomTextFormField(
            controller: _prime,
            label: 'Public prime p',
            keyboardType: TextInputType.number,
            validator: (value) => AppValidators.prime(value, l10n),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: CustomTextFormField(
            controller: _base,
            label: 'Public base g',
            keyboardType: TextInputType.number,
            validator: (value) =>
                AppValidators.base(value, int.tryParse(_prime.text) ?? 0, l10n),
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
            keyboardType: TextInputType.number,
            validator: (value) => AppValidators.positiveInteger(value, l10n),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: CustomTextFormField(
            controller: _privateB,
            label: 'Bob private value b',
            keyboardType: TextInputType.number,
            validator: (value) => AppValidators.positiveInteger(value, l10n),
          ),
        ),
      ],
    ),
    const SizedBox(height: 14),
  ];

  List<Widget> _rsaFields(AppLocalizations l10n) => [
    Row(
      children: [
        Expanded(
          child: CustomTextFormField(
            controller: _rsaP,
            label: 'Prime p',
            keyboardType: TextInputType.number,
            validator: (value) => AppValidators.prime(value, l10n),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: CustomTextFormField(
            controller: _rsaQ,
            label: 'Prime q',
            keyboardType: TextInputType.number,
            validator: (value) => AppValidators.prime(value, l10n),
          ),
        ),
      ],
    ),
    const SizedBox(height: 12),
    CustomTextFormField(
      controller: _rsaE,
      label: 'Public exponent e',
      keyboardType: TextInputType.number,
      validator: (value) => AppValidators.positiveInteger(value, l10n),
    ),
    const SizedBox(height: 12),
  ];

  List<Widget> _sdesFields(AppLocalizations l10n) => [
    CustomTextFormField(
      controller: _key,
      label: 'S-DES 10-bit key',
      keyboardType: TextInputType.number,
      validator: (value) => AppValidators.binary(value, 10, l10n),
    ),
    const SizedBox(height: 12),
  ];
}

class _SimulationStepsView extends StatelessWidget {
  const _SimulationStepsView();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<DhSimulationCubit>().state;
    final result = state.result;
    if (result == null || state.status != DhSimulationStatus.ready) {
      return const SizedBox.shrink();
    }
    if (result.steps.isEmpty) {
      return AppCard(child: Text('The backend returned no simulation steps.'));
    }
    final step = result.steps[state.stepIndex];
    final progress = (state.stepIndex + 1) / result.steps.length;
    final cubit = context.read<DhSimulationCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: 'Simulation steps'),
        LinearProgressIndicator(value: progress),
        const SizedBox(height: 8),
        Text(
          'Step ${state.stepIndex + 1} of ${result.steps.length}',
          textAlign: TextAlign.end,
        ),
        const SizedBox(height: 12),
        _AlgorithmFlowAnimation(
          algorithm: result.algorithm,
          activeStep: state.stepIndex,
          totalSteps: result.steps.length,
        ),
        const SizedBox(height: 14),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: AppCard(
            key: ValueKey(state.stepIndex),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  step.title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(step.explanation),
                const SizedBox(height: 14),
                MonoBlock(value: step.input, title: 'Input', copyable: false),
                const SizedBox(height: 10),
                MonoBlock(value: step.output, title: 'Output', maxLines: 10),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        _SimulationChallenge(
          key: ValueKey('challenge-${result.algorithm}-${state.stepIndex}'),
          algorithm: result.algorithm,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: state.stepIndex > 0 ? cubit.previous : null,
                icon: const Icon(Icons.chevron_left),
                label: Text(AppLocalizations.of(context)!.previous),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton.icon(
                onPressed: state.stepIndex < result.steps.length - 1
                    ? cubit.next
                    : null,
                icon: const Icon(Icons.chevron_right),
                label: Text(AppLocalizations.of(context)!.next),
              ),
            ),
          ],
        ),
        Center(
          child: TextButton.icon(
            onPressed: cubit.restart,
            icon: const Icon(Icons.replay),
            label: const Text('Restart steps'),
          ),
        ),
        const SizedBox(height: 8),
        SectionHeader(title: 'Final result'),
        MonoBlock(value: result.result, title: result.algorithm),
      ],
    );
  }
}

class _ChallengeQuestion {
  final String question;
  final List<String> answers;
  final int correctIndex;
  final String explanation;

  const _ChallengeQuestion({
    required this.question,
    required this.answers,
    required this.correctIndex,
    required this.explanation,
  });
}

class _SimulationChallenge extends StatefulWidget {
  final String algorithm;

  const _SimulationChallenge({super.key, required this.algorithm});

  @override
  State<_SimulationChallenge> createState() => _SimulationChallengeState();
}

class _SimulationChallengeState extends State<_SimulationChallenge> {
  int? _selectedAnswer;
  bool _checked = false;

  _ChallengeQuestion get _question => switch (widget.algorithm.toLowerCase()) {
    'md5' => const _ChallengeQuestion(
      question:
          'Can an MD5 digest be decrypted to recover the original message?',
      answers: [
        'No. Hashing is designed to be one-way.',
        'Yes, with the same hash key.',
        'Yes, with a private key.',
      ],
      correctIndex: 0,
      explanation:
          'MD5 produces a digest. It is not encryption and has no decryption step.',
    ),
    's-des' => const _ChallengeQuestion(
      question: 'How many bits are in the S-DES key used in this lesson?',
      answers: ['10 bits', '8 bits', '128 bits'],
      correctIndex: 0,
      explanation:
          'S-DES uses a 10-bit key and an 8-bit data block. The tiny key is for learning only.',
    ),
    'rsa' => const _ChallengeQuestion(
      question: 'In RSA, which key should stay secret?',
      answers: ['The private key', 'The public key', 'There is no key'],
      correctIndex: 0,
      explanation:
          'The public key can be shared. The matching private key must be kept private.',
    ),
    _ => const _ChallengeQuestion(
      question: 'What do Alice and Bob calculate with Diffie–Hellman?',
      answers: [
        'A matching shared secret',
        'An encrypted message',
        'A message digest',
      ],
      correctIndex: 0,
      explanation:
          'Diffie–Hellman helps two parties agree on a shared secret; it does not encrypt a message by itself.',
    ),
  };

  void _checkAnswer() {
    if (_selectedAnswer == null) return;
    setState(() => _checked = true);
  }

  @override
  Widget build(BuildContext context) {
    final question = _question;
    final answeredCorrectly = _selectedAnswer == question.correctIndex;

    return AnimatedSize(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeInOut,
      alignment: Alignment.topCenter,
      child: _checked && answeredCorrectly
          ? const SizedBox.shrink()
          : AppCard(
              color: context.surfaceAltColor,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Icon(Icons.quiz_outlined, color: context.primaryColor),
                      const SizedBox(width: 8),
                      Text(
                        'Quick challenge',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(question.question),
                  const SizedBox(height: 8),
                  for (var index = 0; index < question.answers.length; index++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Semantics(
                        button: true,
                        selected: _selectedAnswer == index,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: _checked
                              ? null
                              : () => setState(() => _selectedAnswer = index),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: _selectedAnswer == index
                                  ? context.primarySoftColor
                                  : context.surfaceColor,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: _selectedAnswer == index
                                    ? context.primaryColor
                                    : context.borderColor,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  _selectedAnswer == index
                                      ? Icons.radio_button_checked
                                      : Icons.radio_button_off,
                                  color: _selectedAnswer == index
                                      ? context.primaryColor
                                      : context.textMuted,
                                  size: 20,
                                ),
                                const SizedBox(width: 10),
                                Expanded(child: Text(question.answers[index])),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (_checked) ...[
                    const SizedBox(height: 6),
                    Text(
                      '${answeredCorrectly ? 'Correct!' : 'Not quite.'} ${question.explanation}',
                      style: TextStyle(
                        color: answeredCorrectly
                            ? context.successColor
                            : context.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ] else
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: FilledButton.tonal(
                        onPressed: _selectedAnswer == null
                            ? null
                            : _checkAnswer,
                        child: const Text('Check answer'),
                      ),
                    ),
                ],
              ),
            ),
    );
  }
}

class _FlowPhase {
  final String title;
  final IconData icon;

  const _FlowPhase(this.title, this.icon);
}

class _AlgorithmFlowAnimation extends StatelessWidget {
  final String algorithm;
  final int activeStep;
  final int totalSteps;

  const _AlgorithmFlowAnimation({
    required this.algorithm,
    required this.activeStep,
    required this.totalSteps,
  });

  List<_FlowPhase> get _phases => switch (algorithm.toLowerCase()) {
    'md5' => const [
      _FlowPhase('Message', Icons.text_fields_rounded),
      _FlowPhase('Padding', Icons.space_bar_rounded),
      _FlowPhase('Rounds', Icons.loop_rounded),
      _FlowPhase('Digest', Icons.fingerprint_rounded),
    ],
    's-des' => const [
      _FlowPhase('Plaintext', Icons.notes_rounded),
      _FlowPhase('Key schedule', Icons.key_rounded),
      _FlowPhase('Feistel rounds', Icons.sync_alt_rounded),
      _FlowPhase('Ciphertext', Icons.lock_rounded),
    ],
    'rsa' => const [
      _FlowPhase('Choose p, q', Icons.looks_two_rounded),
      _FlowPhase('Calculate n, φ', Icons.calculate_rounded),
      _FlowPhase('Create keys', Icons.vpn_key_rounded),
      _FlowPhase('Transform', Icons.lock_rounded),
    ],
    _ => const [
      _FlowPhase('Public p, g', Icons.public_rounded),
      _FlowPhase('Alice computes A', Icons.person_rounded),
      _FlowPhase('Bob computes B', Icons.person_outline_rounded),
      _FlowPhase('Shared secret', Icons.key_rounded),
    ],
  };

  @override
  Widget build(BuildContext context) {
    final phases = _phases;
    final activePhase = totalSteps == 0
        ? 0
        : ((activeStep * phases.length) ~/ totalSteps).clamp(
            0,
            phases.length - 1,
          );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _MovingDataTrack(
          algorithm: algorithm.toLowerCase(),
          activePhase: activePhase,
          activeStep: activeStep,
          phaseCount: phases.length,
          stepProgress: totalSteps <= 1 ? 1 : activeStep / (totalSteps - 1),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (var index = 0; index < phases.length; index++) ...[
                _AnimatedPhaseNode(
                  phase: phases[index],
                  index: index,
                  active: index == activePhase,
                  complete: index < activePhase,
                ),
                if (index < phases.length - 1)
                  _AnimatedFlowConnector(complete: index < activePhase),
              ],
            ],
          ),
        ),
        const SizedBox(height: 8),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: Text(
            'Now: ${phases[activePhase].title}',
            key: ValueKey(activePhase),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelLarge,
          ),
        ),
      ],
    );
  }
}

class _MovingDataTrack extends StatelessWidget {
  final String algorithm;
  final int activePhase;
  final int activeStep;
  final int phaseCount;
  final double stepProgress;

  const _MovingDataTrack({
    required this.algorithm,
    required this.activePhase,
    required this.activeStep,
    required this.phaseCount,
    required this.stepProgress,
  });

  IconData get _packetIcon => switch (algorithm) {
    'md5' => Icons.fingerprint_rounded,
    's-des' => Icons.lock_rounded,
    'rsa' => Icons.vpn_key_rounded,
    _ => Icons.key_rounded,
  };

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 66,
    child: LayoutBuilder(
      builder: (context, constraints) {
        final trackWidth = (constraints.maxWidth - 36)
            .clamp(0.0, constraints.maxWidth)
            .toDouble();
        final progress = stepProgress.clamp(0.0, 1.0);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Stack(
            alignment: Alignment.centerLeft,
            children: [
              Container(
                height: 4,
                decoration: BoxDecoration(
                  color: context.borderColor,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 650),
                curve: Curves.easeInOutCubic,
                width: trackWidth * progress,
                height: 4,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [context.primaryColor, context.accentColor],
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              for (var index = 0; index < phaseCount; index++)
                Align(
                  alignment: Alignment(
                    phaseCount <= 1 ? 0 : -1 + 2 * index / (phaseCount - 1),
                    0,
                  ),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: index == activePhase ? 14 : 9,
                    height: index == activePhase ? 14 : 9,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: index <= activePhase
                          ? context.primaryColor
                          : context.surfaceColor,
                      border: Border.all(
                        color: index <= activePhase
                            ? context.primaryColor
                            : context.textMuted,
                        width: 2,
                      ),
                    ),
                  ),
                ),
              AnimatedAlign(
                alignment: Alignment(-1 + 2 * progress, 0),
                duration: const Duration(milliseconds: 700),
                curve: Curves.easeInOutCubic,
                child: TweenAnimationBuilder<double>(
                  key: ValueKey(activeStep),
                  tween: Tween(begin: 0, end: 2 * 3.14159),
                  duration: const Duration(milliseconds: 550),
                  curve: Curves.easeOutCubic,
                  builder: (context, rotation, child) => Transform.rotate(
                    angle: rotation,
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(begin: .78, end: 1),
                      duration: const Duration(milliseconds: 450),
                      curve: Curves.easeOutBack,
                      builder: (context, scale, child) =>
                          Transform.scale(scale: scale, child: child),
                      child: child,
                    ),
                  ),
                  child: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: context.primaryColor,
                      boxShadow: [
                        BoxShadow(
                          color: context.primaryColor.withValues(alpha: .32),
                          blurRadius: 14,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Icon(_packetIcon, color: Colors.white, size: 21),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}

class _AnimatedPhaseNode extends StatelessWidget {
  final _FlowPhase phase;
  final int index;
  final bool active;
  final bool complete;

  const _AnimatedPhaseNode({
    required this.phase,
    required this.index,
    required this.active,
    required this.complete,
  });

  @override
  Widget build(BuildContext context) {
    final color = active || complete ? context.primaryColor : context.textMuted;
    return AnimatedScale(
      scale: active ? 1.04 : 1,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutBack,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
        width: 112,
        height: 96,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: active ? context.primarySoftColor : context.surfaceColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: active ? context.primaryColor : context.borderColor,
            width: active ? 2 : 1,
          ),
          boxShadow: active
              ? [
                  BoxShadow(
                    color: context.primaryColor.withValues(alpha: .16),
                    blurRadius: 14,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              child: Icon(
                phase.icon,
                key: ValueKey('${phase.title}-$active-$complete'),
                color: color,
                size: 25,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              phase.title,
              maxLines: 2,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: active ? context.primaryColor : context.textPrimary,
                fontWeight: active ? FontWeight.w800 : FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnimatedFlowConnector extends StatelessWidget {
  final bool complete;

  const _AnimatedFlowConnector({required this.complete});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      width: 26,
      height: 3,
      decoration: BoxDecoration(
        color: complete ? context.primaryColor : context.borderColor,
        borderRadius: BorderRadius.circular(2),
      ),
    ),
  );
}

String _name(String id) => switch (id) {
  'md5' => 'MD5',
  's-des' => 'S-DES',
  'rsa' => 'RSA',
  _ => 'Diffie-Hellman',
};

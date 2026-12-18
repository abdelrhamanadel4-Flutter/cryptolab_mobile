import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../helpers/shared_pref_helper.dart';

import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/auth/presentation/cubit/auth_state.dart';
import '../../features/auth/presentation/forgot_password_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/onboarding_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/auth/presentation/setup_screen.dart';
import '../../features/auth/presentation/profile_screen.dart';
import '../../features/auth/presentation/auth_gate_screen.dart';
import '../../features/chat/domain/entities/chat_conversation.dart';
import '../../features/chat/presentation/chat_list_screen.dart';
import '../../features/chat/presentation/new_chat_screen.dart';
import '../../features/chat/presentation/chat_room_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/learning/domain/entities/lesson_catalog.dart';
import '../../features/learning/presentation/lesson_list_screen.dart';
import '../../features/crypto/presentation/cryptography_playground_screen.dart';
import '../../features/crypto/presentation/simulation/simulation_list_screen.dart';
import '../../features/crypto/presentation/simulation/algorithm_simulation_screen.dart';
import '../../features/crypto/presentation/simulation/simulation_compare_screen.dart';
import '../../features/crypto/presentation/simulation/attack_lab_screen.dart';
import '../../features/learning/presentation/lesson_details_screen.dart';
import '../../features/quiz/presentation/quiz_list_screen.dart';
import '../../features/quiz/presentation/quiz_screen.dart';
import '../../features/progress/presentation/progress_dashboard_screen.dart';
import 'main_shell.dart';
import '../../features/crypto/presentation/secure_data_lab_screen.dart';

class Routes {
  Routes._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String setup = '/setup';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String main = '/main';
  static const String learning = '/learning';
  static const String lesson = '/lesson';
  static const String playground = '/playground';
  static const String simulations = '/simulations';
  static const String simulationDetails = '/simulation-details';
  static const String simulationCompare = '/simulation-compare';
  static const String attackLab = '/attack-lab';
  static const String chats = '/chats';
  static const String chatRoom = '/chat-room';
  static const String newChat = '/new-chat';
  static const String quizzes = '/quizzes';
  static const String quiz = '/quiz';
  static const String progress = '/progress';
  static const String profile = '/profile';
  static const String editProfile = '/profile/edit';
  static const String community = '/community';
  static const String secureDataLab = '/secure-data-lab';

  static Widget _buildLessonDetails(Object? arguments) {
    if (arguments is! Map<String, dynamic>) {
      return const Scaffold(
        body: Center(child: Text('Lesson details unavailable.')),
      );
    }
    final catalog = arguments['catalog'] as LessonCatalog;
    final index = arguments['index'] as int;
    return LessonDetailsScreen(
      lessons: catalog.algorithms,
      initialIndex: index,
    );
  }

  static Widget _buildChatRoom(Object? arguments) {
    if (arguments is! ChatConversation) {
      return const Scaffold(body: Center(child: Text('Chat unavailable.')));
    }
    return AuthGateScreen(
      requireLogin: true,
      child: ChatRoomScreen(conversation: arguments),
    );
  }

  static Widget _buildPlayground(Object? arguments) {
    if (arguments is Map) {
      return CryptographyPlaygroundScreen(
        initialMessage: arguments['message'] as String?,
        initialKey: arguments['key'] as String?,
        initialAlgorithm: arguments['algorithm'] as String? ?? 's-des',
        initialOperation: arguments['operation'] as String? ?? 'decrypt',
        initialTextCiphertext: arguments['textCiphertext'] == true,
      );
    }
    return const CryptographyPlaygroundScreen();
  }

  static Widget _buildQuiz(Object? arguments) {
    if (arguments is! String) {
      return const Scaffold(body: Center(child: Text('Quiz unavailable.')));
    }
    return AuthGateScreen(
      requireLogin: true,
      child: QuizScreen(quizId: arguments),
    );
  }

  static Route<dynamic> onGenerate(RouteSettings settings) {
    final screen = switch (settings.name) {
      splash => const _AuthEntryScreen(),
      onboarding => const OnboardingScreen(),
      setup => const SetupScreen(),
      login => const LoginScreen(),
      register => const RegisterScreen(),
      forgotPassword => const ForgotPasswordScreen(),
      profile => const ProfileScreen(),
      editProfile => const EditProfileScreen(),
      main => const MainShell(requireLogin: false, child: HomeScreen()),
      learning => const LessonListScreen(),
      playground => _buildPlayground(settings.arguments),
      secureDataLab => const SecureDataLabScreen(),
      chats => const AuthGateScreen(
        requireLogin: true,
        child: ChatListScreen(),
      ),
      newChat => const AuthGateScreen(
        requireLogin: true,
        child: NewChatScreen(),
      ),
      chatRoom => _buildChatRoom(settings.arguments),
      quizzes => const AuthGateScreen(
        requireLogin: true,
        child: QuizListScreen(),
      ),
      quiz => _buildQuiz(settings.arguments),
      progress => const AuthGateScreen(
        requireLogin: true,
        child: ProgressDashboardScreen(),
      ),
      simulations => const SimulationListScreen(),
      simulationCompare => const SimulationCompareScreen(),
      attackLab => const AttackLabScreen(),
      simulationDetails => AlgorithmSimulationScreen(
        algorithmId: settings.arguments as String? ?? '',
      ),
      lesson => _buildLessonDetails(settings.arguments),
      _ => const LoginScreen(),
    };
    return MaterialPageRoute<void>(settings: settings, builder: (_) => screen);
  }
}

class _AuthEntryScreen extends StatefulWidget {
  const _AuthEntryScreen();

  @override
  State<_AuthEntryScreen> createState() => _AuthEntryScreenState();
}

class _AuthEntryScreenState extends State<_AuthEntryScreen> {
  bool _routing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _openFor(context.read<AuthCubit>().state);
    });
  }

  Future<void> _openFor(AuthState state) async {
    if (_routing || state.status == AuthStatus.unknown) return;
    _routing = true;
    String? destination;
    switch (state.status) {
      case AuthStatus.authenticated:
        destination = Routes.main;
      case AuthStatus.unauthenticated:
        final onboardingDone =
            await SharedPrefHelper.getBool(SharedPrefHelper.onboardingKey) ??
            false;
        destination = onboardingDone ? Routes.login : Routes.onboarding;
      case AuthStatus.unconfigured:
        destination = Routes.setup;
      case AuthStatus.unknown:
        break;
    }
    if (!mounted) return;
    if (destination != null) {
      Navigator.pushReplacementNamed(context, destination);
    }
  }

  @override
  Widget build(BuildContext context) => BlocListener<AuthCubit, AuthState>(
    listenWhen: (previous, current) => previous.status != current.status,
    listener: (context, state) => _openFor(state),
    child: const Scaffold(body: Center(child: CircularProgressIndicator())),
  );
}

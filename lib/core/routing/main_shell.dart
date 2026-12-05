import 'package:cryptolab_mobile/features/auth/presentation/auth_gate_screen.dart';
import 'package:cryptolab_mobile/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cryptolab_mobile/features/auth/presentation/cubit/auth_state.dart';
import 'package:cryptolab_mobile/features/auth/presentation/profile_screen.dart';
import 'package:cryptolab_mobile/features/chat/presentation/chat_list_screen.dart';
import 'package:cryptolab_mobile/features/home/presentation/home_screen.dart';
import 'package:cryptolab_mobile/features/learning/presentation/lesson_list_screen.dart';
import 'package:cryptolab_mobile/features/crypto/presentation/cryptography_playground_screen.dart';
import 'package:cryptolab_mobile/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class NavCubit extends Cubit<int> {
  NavCubit() : super(0);

  void selectIndex(int index) => emit(index.clamp(0, 4).toInt());
}

class CryptoNavBar extends StatelessWidget {
  const CryptoNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedIndex = context.select<NavCubit, int>((cubit) => cubit.state);
    final l10n = AppLocalizations.of(context)!;
    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: context.read<NavCubit>().selectIndex,
      destinations: [
        NavigationDestination(
          icon: const Icon(Icons.home_outlined),
          label: l10n.navHome,
        ),
        NavigationDestination(
          icon: const Icon(Icons.school_outlined),
          label: l10n.navLearn,
        ),
        NavigationDestination(
          icon: const Icon(Icons.science_outlined),
          label: l10n.playgroundTitle,
        ),
        NavigationDestination(
          icon: const Icon(Icons.chat_bubble_outline_rounded),
          label: l10n.navChat,
        ),
        NavigationDestination(
          icon: const Icon(Icons.person_outlined),
          label: l10n.navProfile,
        ),
      ],
    );
  }
}

class MainShell extends StatelessWidget {
  final Widget child;
  final bool requireLogin;

  const MainShell({super.key, required this.child, this.requireLogin = true});

  @override
  Widget build(BuildContext context) {
    final authState = context.watch<AuthCubit>().state;
    if (requireLogin && authState.status != AuthStatus.authenticated) {
      return AuthGateScreen(requireLogin: true, child: child);
    }
    final selectedIndex = context.select<NavCubit, int>((cubit) => cubit.state);
    final pages = <Widget>[
      child is HomeScreen ? child : const HomeScreen(),
      const LessonListScreen(),
      const CryptographyPlaygroundScreen(),
      authState.status == AuthStatus.authenticated
          ? const ChatListScreen()
          : AuthGateScreen(requireLogin: true, child: const ChatListScreen()),
      authState.status == AuthStatus.authenticated
          ? const ProfileScreen()
          : AuthGateScreen(requireLogin: true, child: const ProfileScreen()),
    ];
    return Scaffold(
      body: IndexedStack(index: selectedIndex, children: pages),
      bottomNavigationBar: const CryptoNavBar(),
    );
  }
}

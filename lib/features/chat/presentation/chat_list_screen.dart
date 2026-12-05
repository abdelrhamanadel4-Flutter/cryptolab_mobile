import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di/injection.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theming/app_color.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../../l10n/app_localizations.dart';
import 'cubit/chat_cubit.dart';
import 'cubit/chat_state.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<ChatCubit>()..loadConversations(),
    child: const _ChatListView(),
  );
}

class _ChatListView extends StatelessWidget {
  const _ChatListView();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppTopBar(
        title: l10n.chatsTitle,
        actions: [
          IconButton(
            tooltip: l10n.newChat,
            onPressed: () => Navigator.pushNamed(context, Routes.newChat),
            icon: const Icon(Icons.add_comment_outlined),
          ),
        ],
      ),
      body: BlocBuilder<ChatCubit, ChatState>(
        builder: (context, state) {
          if (state.status == ChatStatus.loading &&
              state.conversations.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.status == ChatStatus.error && state.conversations.isEmpty) {
            return Center(
              child: Text(state.error?.message ?? l10n.genericError),
            );
          }
          if (state.conversations.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.forum_outlined,
                      size: 52,
                      color: context.primaryColor,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l10n.noChats,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(l10n.noChatsBody, textAlign: TextAlign.center),
                    const SizedBox(height: 18),
                    FilledButton.icon(
                      onPressed: () =>
                          Navigator.pushNamed(context, Routes.newChat),
                      icon: const Icon(Icons.add),
                      label: Text(l10n.newChat),
                    ),
                  ],
                ),
              ),
            );
          }
          final currentUserId = context.read<AuthCubit>().state.user?.uid;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final conversation in state.conversations) ...[
                Builder(
                  builder: (context) {
                    final otherMembers = conversation.memberNames.entries
                        .where((entry) => entry.key != currentUserId)
                        .toList();
                    final name = otherMembers.isEmpty
                        ? 'Learner'
                        : otherMembers.first.value;
                    return AppCard(
                      onTap: () => Navigator.pushNamed(
                        context,
                        Routes.chatRoom,
                        arguments: conversation,
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            child: Text(
                              name.isEmpty ? '?' : name[0].toUpperCase(),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  name,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  l10n.encryptionNotice,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 10),
              ],
            ],
          );
        },
      ),
    );
  }
}

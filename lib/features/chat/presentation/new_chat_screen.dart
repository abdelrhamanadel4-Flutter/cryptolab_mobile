import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di/injection.dart';
import '../../../core/routing/routes.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../l10n/app_localizations.dart';
import 'cubit/chat_cubit.dart';
import 'cubit/chat_state.dart';

class NewChatScreen extends StatelessWidget {
  const NewChatScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<ChatCubit>()..loadRecipients(),
    child: const _NewChatView(),
  );
}

class _NewChatView extends StatelessWidget {
  const _NewChatView();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppTopBar(title: l10n.newChat),
      body: BlocBuilder<ChatCubit, ChatState>(
        builder: (context, state) {
          if (state.status == ChatStatus.loading && state.recipients.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.recipients.isEmpty) {
            return Center(child: Text(state.error?.message ?? l10n.noUsers));
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.chooseRecipient,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 14),
              for (final user in state.recipients)
                AppCard(
                  onTap: () async {
                    final conversation = await context
                        .read<ChatCubit>()
                        .createConversation(user);
                    if (!context.mounted || conversation == null) return;
                    Navigator.pushReplacementNamed(
                      context,
                      Routes.chatRoom,
                      arguments: conversation,
                    );
                  },
                  child: Row(
                    children: [
                      CircleAvatar(child: Text(user.safeName[0].toUpperCase())),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user.safeName,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            if (user.email != null) Text(user.email!),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right),
                    ],
                  ),
                ),
              const SizedBox(height: 10),
            ],
          );
        },
      ),
    );
  }
}

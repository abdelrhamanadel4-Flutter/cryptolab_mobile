import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart';

import '../../../core/di/injection.dart';
import '../../../core/networking/api_constants.dart';
import '../../../core/crypto/sdes_cipher.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theming/app_color.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/mono_block.dart';
import '../../../core/widgets/security_notice.dart';
import '../../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/entities/chat_conversation.dart';
import 'cubit/chat_cubit.dart';
import 'cubit/chat_state.dart';

class ChatRoomScreen extends StatelessWidget {
  final ChatConversation conversation;

  const ChatRoomScreen({super.key, required this.conversation});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<ChatCubit>()..openConversation(conversation),
    child: _ChatRoomView(conversation: conversation),
  );
}

class _ChatRoomView extends StatefulWidget {
  final ChatConversation conversation;

  const _ChatRoomView({required this.conversation});

  @override
  State<_ChatRoomView> createState() => _ChatRoomViewState();
}

class _ChatRoomViewState extends State<_ChatRoomView> {
  static const _screenSecurity = MethodChannel('cryptolab/screen_security');

  final _message = TextEditingController();
  final _key = TextEditingController();

  @override
  void initState() {
    super.initState();
    unawaited(_setScreenSecure(true));
  }

  Future<void> _setScreenSecure(bool secure) async {
    try {
      await _screenSecurity.invokeMethod<void>('setSecure', <String, Object>{
        'enabled': secure,
      });
    } on MissingPluginException {
      // Screenshot blocking is implemented by the Android host activity.
    } on PlatformException {
      // Keep the chat usable if the platform cannot apply the secure flag.
    }
  }

  @override
  void dispose() {
    unawaited(_setScreenSecure(false));
    _message.dispose();
    _key.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppTopBar(title: '${l10n.chatWith} ${_recipientName()}'),
      scroll: false,
      body: BlocBuilder<ChatCubit, ChatState>(
        builder: (context, state) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SecurityNotice(
              title: l10n.encryptionNotice,
              message: l10n.chatKeyBody,
              tone: NoticeTone.warning,
            ),
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton.icon(
                onPressed: _showKeyDialog,
                icon: const Icon(Icons.key_rounded),
                label: Text(
                  state.chatKey == null ? l10n.enterChatKey : l10n.chatKeyLabel,
                ),
              ),
            ),
            if (state.error != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  state.error!.message,
                  style: TextStyle(color: context.dangerColor),
                ),
              ),
            Expanded(
              child:
                  state.status == ChatStatus.loading && state.messages.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : state.messages.isEmpty
                  ? Center(child: Text(l10n.noMessagesYet))
                  : ListView.builder(
                      reverse: true,
                      itemCount: state.messages.length,
                      itemBuilder: (context, index) {
                        final message =
                            state.messages[state.messages.length - 1 - index];
                        final isMine =
                            message.senderId ==
                            context.read<AuthCubit>().state.user?.uid;
                        return Align(
                          alignment: isMine
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth: MediaQuery.sizeOf(context).width * .78,
                            ),
                            child: AppCard(
                              color: isMine ? context.primarySoftColor : null,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  MonoBlock(
                                    value: _displayCiphertext(
                                      message.ciphertext,
                                    ),
                                    title: l10n.encryptedLabel,
                                    maxLines: 3,
                                  ),
                                  Align(
                                    alignment: AlignmentDirectional.centerEnd,
                                    child: TextButton.icon(
                                      onPressed: () => _decryptInPlayground(
                                        message.ciphertext,
                                        state.chatKey,
                                      ),
                                      icon: const Icon(Icons.lock_open_rounded),
                                      label: Text(l10n.decryptInPlayground),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        message.createdAt == null
                                            ? ''
                                            : DateFormat.jm().format(
                                                message.createdAt!.toLocal(),
                                              ),
                                        style: Theme.of(
                                          context,
                                        ).textTheme.labelSmall,
                                      ),
                                      if (isMine) ...[
                                        const SizedBox(width: 6),
                                        Icon(
                                          Icons.done,
                                          size: 14,
                                          color: context.successColor,
                                        ),
                                        Text(
                                          message.status,
                                          style: Theme.of(
                                            context,
                                          ).textTheme.labelSmall,
                                        ),
                                      ],
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: TextField(
                    controller: _message,
                    minLines: 1,
                    maxLines: 4,
                    maxLength: ApiLimits.chatMessageMaxLength,
                    decoration: InputDecoration(
                      hintText: l10n.typeMessage,
                      counterText: '',
                    ),
                  ),
                ),
                IconButton.filled(
                  onPressed: state.chatKey == null || state.isSending
                      ? null
                      : _send,
                  tooltip: l10n.sendMessage,
                  icon: state.isSending
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.send_rounded),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _displayCiphertext(String ciphertext) =>
      ciphertext.startsWith(SdesCipher.ciphertextPrefix)
      ? ciphertext.substring(SdesCipher.ciphertextPrefix.length)
      : ciphertext;

  void _decryptInPlayground(String ciphertext, String? key) {
    Navigator.of(context).pushNamed(
      Routes.playground,
      arguments: <String, Object>{
        'message': _displayCiphertext(ciphertext),
        'key': key ?? '',
        'algorithm': 's-des',
        'operation': 'decrypt',
        'textCiphertext': true,
      },
    );
  }

  String _recipientName() {
    final userId = context.read<AuthCubit>().state.user?.uid;
    final recipients = widget.conversation.memberNames.entries
        .where((entry) => entry.key != userId)
        .toList();
    return recipients.isEmpty ? 'Learner' : recipients.first.value;
  }

  Future<void> _send() async {
    final sent = await context.read<ChatCubit>().send(_message.text);
    if (sent && mounted) _message.clear();
  }

  Future<void> _showKeyDialog() async {
    final l10n = AppLocalizations.of(context)!;
    _key.clear();
    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final formKey = GlobalKey<FormState>();
        return AlertDialog(
          title: Text(l10n.chatKeyTitle),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.chatKeyHelp),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _key,
                  keyboardType: TextInputType.number,
                  maxLength: 10,
                  validator: (value) =>
                      value == null || !RegExp(r'^[01]{10}$').hasMatch(value)
                      ? l10n.validationKey
                      : null,
                  decoration: InputDecoration(
                    labelText: l10n.chatKeyLabel,
                    hintText: l10n.chatKeyHint,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
            ),
            FilledButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Navigator.pop(dialogContext, true);
                }
              },
              child: Text(l10n.saveKey),
            ),
          ],
        );
      },
    );
    if (saved == true && mounted) {
      await context.read<ChatCubit>().saveChatKey(_key.text);
    }
  }
}

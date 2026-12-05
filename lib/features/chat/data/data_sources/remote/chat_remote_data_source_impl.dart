import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/firebase/firebase_service.dart';
import '../../../../../core/networking/api_error_model.dart';
import '../../../../../core/networking/api_result.dart';
import '../../../../auth/domain/entities/app_user.dart';
import '../../../domain/entities/chat_conversation.dart';
import '../../../domain/entities/chat_message.dart';
import 'chat_remote_data_source.dart';

@Injectable(as: ChatRemoteDataSource)
class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  static const _users = 'public_profiles';
  static const _conversations = 'chat_conversations';

  FirebaseFirestore get _firestore => FirebaseService.firestore;

  @override
  Future<ApiResult<List<AppUser>>> getRecipients(String currentUserId) async {
    if (!FirebaseService.isReady) {
      return const ApiResult.failure(_notConfigured);
    }
    try {
      final snapshot = await _firestore.collection(_users).get();
      final users = snapshot.docs
          .where((doc) => doc.id != currentUserId)
          .map((doc) {
            final data = doc.data();
            return AppUser(
              uid: doc.id,
              email: data['email'] as String?,
              displayName: data['displayName'] as String?,
              photoUrl: data['photoUrl'] as String?,
              createdAt: _date(data['createdAt']),
            );
          })
          .toList(growable: false);
      return ApiResult.success(users);
    } catch (error) {
      return ApiResult.failure(_error(error));
    }
  }

  @override
  Stream<List<ChatConversation>> watchConversations(String userId) {
    if (!FirebaseService.isReady) {
      return Stream.error(StateError('Firebase is not configured'));
    }
    return _firestore
        .collection(_conversations)
        .where('memberIds', arrayContains: userId)
        .snapshots()
        .map((snapshot) {
          final conversations = snapshot.docs.map(_conversation).toList();
          conversations.sort((a, b) {
            final aDate = a.updatedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
            final bDate = b.updatedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
            return bDate.compareTo(aDate);
          });
          return conversations;
        });
  }

  @override
  Future<ApiResult<ChatConversation>> createConversation(
    AppUser currentUser,
    AppUser recipient,
  ) async {
    if (!FirebaseService.isReady) {
      return const ApiResult.failure(_notConfigured);
    }
    try {
      final memberIds = [currentUser.uid, recipient.uid]..sort();
      final id = memberIds.join('_');
      final names = <String, String>{
        currentUser.uid: currentUser.safeName,
        recipient.uid: recipient.safeName,
      };
      final reference = _firestore.collection(_conversations).doc(id);
      final existing = await reference.get();
      if (!existing.exists) {
        await reference.set({
          'memberIds': memberIds,
          'memberNames': names,
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
        });
      }
      return ApiResult.success(
        ChatConversation(id: id, memberIds: memberIds, memberNames: names),
      );
    } catch (error) {
      return ApiResult.failure(_error(error));
    }
  }

  @override
  Stream<List<ChatMessage>> watchMessages(String conversationId) {
    if (!FirebaseService.isReady) {
      return Stream.error(StateError('Firebase is not configured'));
    }
    return _firestore
        .collection(_conversations)
        .doc(conversationId)
        .collection('messages')
        .orderBy('createdAt')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) {
                final data = doc.data();
                return ChatMessage(
                  id: doc.id,
                  senderId: data['senderId'] as String? ?? '',
                  recipientId: data['recipientId'] as String? ?? '',
                  ciphertext: data['ciphertext'] as String? ?? '',
                  createdAt: _date(data['createdAt']),
                  status: data['status'] as String? ?? 'sent',
                );
              })
              .toList(growable: false),
        );
  }

  @override
  Future<ApiResult<void>> sendEncryptedMessage({
    required String conversationId,
    required String senderId,
    required String recipientId,
    required String ciphertext,
  }) async {
    if (!FirebaseService.isReady) {
      return const ApiResult.failure(_notConfigured);
    }
    try {
      final room = _firestore.collection(_conversations).doc(conversationId);
      final message = room.collection('messages').doc();
      final batch = _firestore.batch();
      batch.set(message, {
        'senderId': senderId,
        'recipientId': recipientId,
        'ciphertext': ciphertext,
        'createdAt': FieldValue.serverTimestamp(),
        'status': 'sent',
      });
      batch.update(room, {'updatedAt': FieldValue.serverTimestamp()});
      await batch.commit();
      return const ApiResult.success(null);
    } catch (error) {
      return ApiResult.failure(_error(error));
    }
  }

  ChatConversation _conversation(
    QueryDocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    final rawNames = data['memberNames'];
    final names = rawNames is Map
        ? rawNames.map(
            (key, value) => MapEntry(key.toString(), value.toString()),
          )
        : <String, String>{};
    return ChatConversation(
      id: doc.id,
      memberIds: (data['memberIds'] as List<dynamic>? ?? const [])
          .whereType<String>()
          .toList(growable: false),
      memberNames: names,
      updatedAt: _date(data['updatedAt']),
    );
  }

  DateTime? _date(Object? value) => switch (value) {
    Timestamp timestamp => timestamp.toDate(),
    DateTime date => date,
    _ => null,
  };

  ApiErrorModel _error(Object error) =>
      ApiErrorModel(code: 'firestore', message: error.toString());

  static const _notConfigured = ApiErrorModel(
    code: 'not_configured',
    message: 'Firebase is not configured',
  );
}

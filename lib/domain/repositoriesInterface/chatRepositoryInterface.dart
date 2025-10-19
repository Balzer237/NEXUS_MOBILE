import 'package:nexus_mobile1/domain/entities/message.entity.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/MediaSchema.dart';

interface class ChatServiceInterface {
   onNewMessage() {}
   onTypingEvent(){}
   joinConversation(String conversationId)async{}
   leaveConversation(String conversationId)async{}
  /// ---- CONVERSATIONS ----
  fetchConversations({required DateTime startDate, int limit=20}){}
 deleteConversation(String conversationId){}

  /// ---- MESSAGES ----
   fetchMessages(String conversationId, {required DateTime before, int limit = 20}){}
  sendMessage({
    required String type,
    required String senderID,
    String ?receiverId,
    String? conversationId,
    List<MediaSchema>? attachments,
    String? replyTo,
    required String content,
  }){}
  deleteMessage(String messageId){}
  editMessage(String messageId, String newContent){}
  markMessageAsRead(String messageId,String userId){}

  /// ---- SYNCHRONISATION ----
  syncNewMessages(){}
  sendTypingStop(String conversationId){}
  sendTypingStart(String conversationId){}


  /// ---- UTILITAIRES ----
  clearLocalCache(){}
}

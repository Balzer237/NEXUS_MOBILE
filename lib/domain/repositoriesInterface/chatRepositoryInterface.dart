import 'package:nexus_mobile1/domain/entities/message.entity.dart';
import 'package:nexus_mobile1/domain/entities/userEntity.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/MediaSchema.dart';

interface class ChatServiceInterface {
  getAllPendingMessage({required DateTime after}){}
  receivePendingMessageEvent(){}
   onNewMessage() {}
   onTypingEvent(){}
   joinConversation(String conversationId)async{}
   leaveConversation(String conversationId)async{}
  /// ---- CONVERSATIONS ----
  watchConversations(){}
  deleteConversation(String conversationId){}
  getOldMessageOfConversation({required String conversationId,required DateTime before, int? limit=50}){}

  /// ---- MESSAGES ----
   watchMessages(String conversationId){}
  sendMessage({
    required UserEntity sender,
    required String type,
    String? receiverId,
    String? conversationId,
    List<String>? attachments,
    String? replyTo,
    required String content,
  }){}
  deleteMessage(String messageId){}
  editMessage(String messageId, String newContent){}
  markMessageAsRead(String messageId,String userId){}

  /// ---- SYNCHRONISATION ----
  sendTypingStop(String conversationId){}
  sendTypingStart(String conversationId){}


  /// ---- UTILITAIRES ----
  clearLocalCache(){}
}

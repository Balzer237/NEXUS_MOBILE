import 'package:get/get.dart';
import 'package:nexus_mobile1/domain/entities/userEntity.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/MessageSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/conversationSchema.dart';
import 'package:nexus_mobile1/infrastructure/repositoryImplementation/dio/chatService.dart';

class ConversationController extends GetxController {
  final ChatService chatService;

  RxList<ConversationSchema> conversations = <ConversationSchema>[].obs;
  RxBool conversationIsLoading = false.obs;
  RxBool allConversationIsLoading = false.obs;
  RxBool allMessageOfConversationIsLoading = false.obs;
  RxBool getMessageOfConversationIsLoading = false.obs;


  RxString searchQuery = ''.obs;

  ConversationController(this.chatService);
  joinConversation({required String conversationId})async{
    chatService.joinConversation(conversationId);

  }
  leaveConversation(String conversationId)async{
    chatService.leaveConversation(conversationId);
  }

  syncConversations({ required DateTime startDate, int limit = 20}) async {
    chatService.syncConversations(startDate: startDate,limit: limit);
  }

  Stream<List<ConversationSchema>> watchConversations() {
      return chatService.watchConversations();

  }

  syncMessage({required DateTime lastSyncDate}){
    chatService.syncMessage(lastSyncDate: lastSyncDate);
  }

  Stream<List<MessageSchema>> watchMessages(String conversationId) {
    return chatService.watchMessages(conversationId);
  }

  Future<void> sendMessage({
    required UserEntity sender,
    required String type,
    String? receiverId,
    String? conversationId,
    List<String>? attachments,
    String? replyTo,
    required String content,
  }) async{
     chatService.sendMessage(sender: sender, type: type, content: content);
  }
  Future<void> deleteMessage(String messageId) async {
    chatService.deleteMessage(messageId);
  }

  Future<void> editMessage(String messageId, String newContent) async {
    chatService.editMessage(messageId, newContent);
  }
  Future<void> markMessageAsRead(String messageId, String userId) async {
    chatService.markMessageAsRead(messageId, userId);
  }

  void sendTypingStart(String conversationId) {
   chatService.sendTypingStart(conversationId);
  }

  void sendTypingStop(String conversationId) {
   chatService.sendTypingStop(conversationId);
  }


  /// Gestion du cache
  void clearCache(){}
}

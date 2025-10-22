import 'package:get/get.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/conversationSchema.dart';
import 'package:nexus_mobile1/infrastructure/repositoryImplementation/dio/chatService.dart';

class ConversationController extends GetxController {
  final ChatService chatService;

  RxList<ConversationSchema> conversations = <ConversationSchema>[].obs;
  RxBool isLoading = false.obs;
  RxString searchQuery = ''.obs;

  ConversationController(this.chatService);

  /// Initialisation
  // Future<void> loadConversations({bool refresh = false}){}
  // Future<void> refreshConversations(){}
  // Future<void> searchConversations(String query){}
  // Future<void> deleteConversation(String conversationId){}
  //
  // /// Actions utilisateur
  // Future<void> openConversation(String conversationId){}
  // Future<void> markAsRead(String conversationId){}

  /// Temps réel
  void listenToIncomingMessages(){}
  void listenToConversationUpdates(){}
  void listenToTypingStatus(){}

  /// Gestion du cache
  void clearCache(){}
}

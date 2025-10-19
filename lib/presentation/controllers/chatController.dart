import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:nexus_mobile1/domain/entities/message.entity.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/MessageSchema.dart';
import 'package:nexus_mobile1/infrastructure/repositoryImplementation/dio/chatService.dart';

class ChatController extends GetxController {
  final ChatService chatService;
  late final String conversationId;

  RxList<MessageSchema> messages = <MessageSchema>[].obs;
  RxBool isLoading = false.obs;
  RxBool isPaginating = false.obs;
  RxBool hasMore = true.obs;
  RxBool isTyping = false.obs;

  ChatController(this.chatService, this.conversationId);

  /// ---- CHARGEMENT ----
  Future<void> loadInitialMessages(){};
  Future<void> loadOlderMessages(){};
  Future<void> refreshMessages(){};

  /// ---- ENVOI ----
  Future<void> sendMessage(String content, {MessageType type = MessageType.text}){};
  Future<void> resendPendingMessage(String messageId){};

  /// ---- RÉCEPTION ----
  void handleIncomingMessage(MessageSchema message){};
  void updateMessageStatus(String messageId, MessageStatus status){};

  /// ---- STATUTS ----
  Future<void> markAllAsRead(){};
  void listenToTyping(){};
  void sendTyping(bool isTyping){};

  /// ---- SCROLL / UI ----
  void scrollToBottom(ScrollController controller){};
  void maintainScrollPositionOnNewData(ScrollController controller){};
}

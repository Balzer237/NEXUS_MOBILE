import 'dart:async';

import 'package:nexus_mobile1/auther/configuration/dioConfiguration.dart';
import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:nexus_mobile1/auther/utils/onlyneVerification.dart';
import 'package:nexus_mobile1/domain/entities/conversation.entity.dart';
import 'package:nexus_mobile1/domain/entities/message.entity.dart';
import 'package:nexus_mobile1/domain/entities/userEntity.dart';
import 'package:nexus_mobile1/domain/repositoriesInterface/chatRepositoryInterface.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/objectBoxService.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/MessageSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/avatarSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/conversationSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/userSchema.dart';
import 'package:nexus_mobile1/infrastructure/sharePreference/appSharedPref.dart';
import 'package:nexus_mobile1/objectbox.g.dart';
import 'package:objectbox/objectbox.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:nexus_mobile1/auther/configuration/urlConfig.dart';

class ChatService implements ChatServiceInterface {
  final instanceDio = DioConfig.instance;


  final StreamController<Map<String, dynamic>> _typingController = StreamController.broadcast();
  final StreamController<MessageSchema> _messageStreamController = StreamController.broadcast();

  Stream<MessageSchema>  onNewMessage (){
    return _messageStreamController.stream;
  }
  Stream<Map<String, dynamic>>  onTypingEvent(){
    return _typingController.stream;
  }

  late IO.Socket socket;

  /// ---- SOCKET ----
  Future initSocketConnection() async{
    print('initiation du socket');
    final token =await AppSharedPreference.getToken();
    print('le token $token');
    socket = IO.io(
      '${UrlConfig.BaseUrl()}/chat',
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .setQuery({'token': token})
          .build(),
    );
    print('juste apres $socket');
    socket.connect();
    socket.onConnect((_) => {
      _listenIncomingMessages(),
      _listenTypingEvents(),
    });
    socket.onDisconnect((_) => print(' Disconnected'));
    socket.onConnectError((err) => print(' Socket error: $err'));
    socket.onError((err) => print(' socket.onError: $err'));


  }

  /// ---- RECONNEXION ----
  Future<void> handleNetworkReconnect() async {
    final objectboxInstance = ObjectBoxService.instance;
    final box = objectboxInstance.messageBox;

    final pending = box.query(MessageSchema_.localStatus.equals("${EntitiesStatus.PENDING}")).build().find();
    final toDelete = box.query(MessageSchema_.localStatus.equals("${EntitiesStatus.DELETEPENDING}")).build().find();
    final toRead = box.query(MessageSchema_.localStatus.equals("${EntitiesStatus.READPENDING}")).build().find();
    final toUpdate = box.query(MessageSchema_.localStatus.equals("${EntitiesStatus.UPDATEPENDING}")).build().find();
print('lors de la reconnexion $pending, $toDelete,$toRead');
    for (var msg in pending) {
      socket.emit('message:send', {
        'senderID': msg.author,
        if(msg.receiverId!=null)'receiverId': msg.receiverId,
        if(msg.conversation!=null)'conversationId': msg.conversation,
        'content': msg.content,
        if(msg.replyTo!=null)'replyTo':msg.replyTo,
        if(msg.attachments!=null)'attachments':msg.attachments,
      });
      msg.localStatus = EntitiesStatus.SEND as String;
      box.put(msg);
    }

    for (var msg in toDelete) {
      socket.emit('message:delete', {'id': msg.serverId});
      msg.localStatus = EntitiesStatus.SEND as String;
      box.put(msg);
    }

    for (var msg in toRead) {
      socket.emit('message:seen', {'id': msg.serverId});
      msg.localStatus = EntitiesStatus.SEND as String;
      box.put(msg);
    }
    for (var msg in toUpdate) {
      socket.emit('message:update', {'id': msg.serverId, 'newContent':msg.content,'updatedAt':msg.updatedAt});
      msg.localStatus = EntitiesStatus.SEND as String;
      box.put(msg);
    }
  }

  void _listenIncomingMessages(){
    final objectboxInstance = ObjectBoxService.instance;
    socket.on('message:new', (data)  {
      print(' Nouveau message reçu : $data');
      AppSharedPreference.saveLastMessageDate(lastDate: DateTime.now());
      final entity = MessageEntity.fromJson(data);
      try {
        final msg = MessageSchema.fromEntity(entity);
        // Sauvegarde locale
        var exist = objectboxInstance.messageBox.query(MessageSchema_.serverId.equals(msg.serverId??'')).build().findFirst();
        if(exist!=null){
          print('exist.....');
          exist = msg;
          objectboxInstance.messageBox.put(exist);
        }else{
          print('exist pas.....');
          objectboxInstance.messageBox.put(msg);
          _messageStreamController.add(msg);
        }
      } catch (e) {
        print(' Erreur parsing message entrant : $e');
      }
    });
  }

  Future<void> getAllPendingMessage({required DateTime after})async{
    
    if(CheckConnectivity.isConnected){
      print('debut avec la date $after');
      socket.emit('message:sync',{'lastSyncDate':"2025-10-26T07:04:16.034Z"});
    }
    print('not data for getPending message');

  }

  /// ---- CONVERSATIONS ----
 Future<List<MessageSchema>> getOldMessageOfConversation({required String conversationId,required DateTime before, int? limit=50})async{
   final objectboxInstance = ObjectBoxService.instance;
    final dio = instanceDio.getDio();
    final query={
      'before':before,
      'limit':limit,
      'conversationId':conversationId
    };
    try{
      final result = await dio.get('/chat/conversation/oll_message',queryParameters:query);
      final List<MessageEntity> messages = result.map((m)=>MessageEntity.fromJson(m)).toList();
      final List<MessageSchema> messageSch=[];
      for(MessageEntity m in messages){
        final messageSchema = MessageSchema(
            localStatus: EntitiesStatus.SEND as String,
            content: m.content,
            type: m.type,
            status: m.status,

            createdAt: m.createdAt,
            updatedAt: m.updatedAt
        );
        messageSchema.serverId = m.id;
        messageSch.add(messageSchema);
        objectboxInstance.messageBox.put(messageSchema);
      }
      return messageSch;
    }catch(e){
      throw Exception('interna error ${e}');
    }
  }
  joinConversation(String conversationId)async{
    if (await CheckConnectivity.isConnected){
      print('ideeee ${conversationId}');
      socket.emit('conversation:join',{'conversationId':conversationId});
    }
  }
  leaveConversation(String conversationId)async{
    if (await CheckConnectivity.isConnected){
      print('ideeee2222 ${conversationId}');
      socket.emit('conversation:leave',{'conversationId':conversationId});
    }
  }
  Stream<List<ConversationSchema>> watchConversations() {
    final objectboxInstance = ObjectBoxService.instance;
    final box = objectboxInstance.conversationBox;
    final query = box.query().order(ConversationSchema_.updatedAt, flags: Order.descending);
    final buildQuery = query;
    return buildQuery.watch(triggerImmediately:true).map((query)=>query.find());
  }

  Future<void> syncConversations({ required DateTime startDate, int limit = 20}) async {
    final objectboxInstance = ObjectBoxService.instance;
    final box = objectboxInstance.conversationBox;
    print('debut de la synchronisation de la conversation');
    if (await CheckConnectivity.isConnected) {
      try {
        final dio = instanceDio.getDio();
        final queryParams = {
          'limit': limit,
         'before': startDate.toIso8601String(),
        };
        final result = await dio.get('/chat/user/conversations', queryParameters: queryParams);
        final List data = result.data['data'];

        for (var json in data) {
          print('une conversation $json');
          final entity = COnversationEntity.fromJson(json);
          print('son entity $entity');
          final schema = ConversationSchema(
            createdAt: entity.createdAt,
            updatedAt: entity.updatedAt,
            messageCount: entity.messageCount,
            lastActivity: entity.lastActivity,
            recipientId: entity.recipientId,
            recipientName: entity.recipientName,
            recipientReputationScore: entity.recipientReputation_score,
            recipientLevel: entity.recipientLevel,
            acceptTopic: entity.acceptTopic,
            allowInvites: entity.allowInvites,
          )..serverId = entity.id;
          schema.recipientAvatar.target= AvatarSchema.fromEntity(entity.recipientAvatar);
          print('le schema final $schema');
          box.put(schema);
        }
      } catch (e) {
        print('Error fetching conversations: $e');
      }
    }
  }

  Future<void> deleteConversation(String conversationId) async {
    final objectboxInstance = ObjectBoxService.instance;
    final box = objectboxInstance.conversationBox;
    final query = box.query(ConversationSchema_.serverId.equals(conversationId)).build();
    final result = query.findFirst();

    if (result != null) {
      if (await CheckConnectivity.isConnected) {
        socket.emit('conversation:delete', {'id': conversationId});
        box.remove(result.id);
      } else {
        result.localStatus = EntitiesStatus.DELETEPENDING as String;
        result.updatedAt = DateTime.now();
        box.put(result);
      }
    }
  }

  /// ---- MESSAGES ----
  syncMessage({required DateTime lastSyncDate}){
  socket.emit('message:sync',{lastSyncDate:lastSyncDate});
  }
  void receivePendingMessageEvent() {
    final objectboxInstance = ObjectBoxService.instance;
    final box = objectboxInstance.messageBox;

    socket.on('messages:batch', (data) {
      if (data is List) {
        for (final msg in data) {
          final entity = MessageEntity.fromJson(Map<String, dynamic>.from(msg));

          final schema = MessageSchema.fromEntity(entity);
          box.put(schema);
        }

        print(' ${data.length} messages batch enregistrés.');
      } else {
        print(' Données invalides reçues pour message:batch');
      }
    });
  }

  Stream<List<MessageSchema>> watchMessages(String conversationId) {
    final objectboxInstance = ObjectBoxService.instance;
    final box = objectboxInstance.messageBox;

    final query = box.query(MessageSchema_.conversation.equals(conversationId))
      ..order(MessageSchema_.createdAt, flags: Order.descending);

    return query.watch(triggerImmediately: true).map((_)=>query.build().find());
  }

  Future<MessageSchema> sendMessage({
    required UserEntity sender,
    required String type,
    String? receiverId,
    String? conversationId,
    List<String>? attachments,
    String? replyTo,
    required String content,
  }) async {
    final objectboxInstance = ObjectBoxService.instance;
    final messageBox = objectboxInstance.messageBox;
    final connected = await CheckConnectivity.isConnected;

    final message = MessageSchema(
      conversation: conversationId??null,
      content: content,
      receiverId: receiverId ??null,
      type: type,
      replyTo:replyTo??replyTo,
     localStatus: connected ? "${EntitiesStatus.SEND}" : "${EntitiesStatus.PENDING}",
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    message.author.target = UserSchema.fromEntity(sender);
    message.readBy.add(ReadBy.fromEntity(sender.id));
    message.attachments.addAll(attachments!=null?attachments.map((a)=>Attachments.fromEntity(a)):[]);

    messageBox.put(message);

    if (connected) {
      socket.emit('message:send', {
        'senderID': sender.id,
        if(receiverId!=null)'receiverId': receiverId,
        if(conversationId!=null)'conversationId': conversationId,
        'content': content,
        if(replyTo!=null)'replyTo':replyTo,
        if(attachments!=null)'attachments': attachments,
      });
    }

    return message;
  }

  Future<void> deleteMessage(String messageId) async {
    final objectboxInstance = ObjectBoxService.instance;
    final box = objectboxInstance.messageBox;
    final query = box.query(MessageSchema_.serverId.equals(messageId)).build();
    final message = query.findFirst();

    if (message == null) return;

    if (await CheckConnectivity.isConnected) {
      socket.emit('message:delete', {'id': messageId});
      box.remove(message.id);
    } else {
      message.localStatus = EntitiesStatus.DELETEPENDING as String;
      message.updatedAt = DateTime.now();
      box.put(message);
    }
  }

  Future<void> editMessage(String messageId, String newContent) async {
    final objectboxInstance = ObjectBoxService.instance;
    final box = objectboxInstance.messageBox;
    final query = box.query(MessageSchema_.serverId.equals(messageId)).build();
    final message = query.findFirst();

    if (message == null) return;

    message.content = newContent;
    message.updatedAt = DateTime.now();

    if (await CheckConnectivity.isConnected) {
      socket.emit('message:update', {'id': messageId, 'content': newContent});
      message.localStatus = EntitiesStatus.SEND as String;
    } else {
      message.localStatus = EntitiesStatus.UPDATEPENDING as String;
    }

    box.put(message);
  }

  Future<void> markMessageAsRead(String messageId, String userId) async {
    final objectboxInstance = ObjectBoxService.instance;
    final box = objectboxInstance.messageBox;
    final query = box.query(MessageSchema_.serverId.equals(messageId)).build();
    final message = query.findFirst();

    if (message == null) return;

    if (!message.readBy.contains(userId)) message.readBy.add(ReadBy.fromEntity(userId));

    if (await CheckConnectivity.isConnected) {
      socket.emit('message:seen', {'id': messageId});
      message.localStatus = EntitiesStatus.SEND as String;
    } else {
      message.localStatus = EntitiesStatus.READPENDING as String;
    }

    box.put(message);
  }

 

  void sendTypingStart(String conversationId) {
    if (CheckConnectivity.isConnected) {
      socket.emit('user:typing:start', {'conversationId': conversationId});
    }
  }

  void sendTypingStop(String conversationId) {
    if (CheckConnectivity.isConnected) {
      socket.emit('user:typing:stop', {'conversationId': conversationId});
    }
  }

  Future<void> clearLocalCache() async {
    final objectboxInstance = ObjectBoxService.instance;
    objectboxInstance.messageBox.removeAll();
    objectboxInstance.conversationBox.removeAll();
  }
  
  /// ---- TYPING ----
    void _listenTypingEvents() {
      socket.on('user:typing:start', (data) {
        print(' ${data['username']} est en train d’écrire...');
        _typingController.add({'event': 'start', 'data': data});
      });

      socket.on('user:typing:stop', (data) {
        print(' ${data['username']} a arrêté de taper.');
        _typingController.add({'event': 'stop', 'data': data});
      });
    }

    /// ---- FERMETURE ----
    void dispose() {
      _messageStreamController.close();
      _typingController.close();
      socket.dispose();
  }
  
}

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
import 'package:nexus_mobile1/infrastructure/objectBox/schema/conversationSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/userSchema.dart';
import 'package:nexus_mobile1/infrastructure/sharePreference/appSharedPref.dart';
import 'package:nexus_mobile1/objectbox.g.dart';
import 'package:objectbox/objectbox.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:nexus_mobile1/auther/configuration/urlConfig.dart';

class ChatService implements ChatServiceInterface {
  final instanceDio = DioConfig.instance;
  final objectboxInstance = ObjectBoxService.instance;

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
  void initSocketConnection() {
    socket = IO.io(
      '${UrlConfig.BaseUrl()}/chat',
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .enableAutoConnect()
          .build(),
    );

    socket.onConnect((_) => print('Connected to socket'));
    socket.onDisconnect((_) => print(' Disconnected'));
    socket.onConnectError((err) => print(' Socket error: $err'));
    _listenIncomingMessages();
    _listenTypingEvents();
  }

  Future<void> getAllPendingMessage({required DateTime after,required int limit})async{
    final messageBox = objectboxInstance.messageBox;
    final conversationBox = objectboxInstance.conversationBox;
    final queryParameter={
      'after':after,
      'limit':limit
    };
    try{
      final dio = instanceDio.getDio();
      print('recuperation des messages');
      final result = await dio.get('/conversation/pending_message',queryParameters:queryParameter);
      print('le resultat ${result}');
      final List<MessageEntity> msg = result.data.map((r)=>MessageEntity.fromJson(r)).toList();
       List<MessageSchema> finalResult=[];
      for(MessageEntity m in msg){
        final newMessageSchema = MessageSchema.fromEntity(m);

        print('je suis le new message ${newMessageSchema}');

        final ConversationSchema? conversation= conversationBox.query(ConversationSchema_.serverId.equals(newMessageSchema.conversation)).build().findFirst();
        if(conversation!=null){
          print('la conversation ${conversation}');
          conversation.lastMessage.target=newMessageSchema;
        }
        messageBox.put(newMessageSchema);
        finalResult.add(newMessageSchema);
        print('new message ${newMessageSchema}');
      }
    }catch(e){
      throw Exception('error fetching pending message');
    }
  }
  /// ---- CONVERSATIONS ----
 Future<List<MessageSchema>> getOldMessageOfConversation({required String conversationId,required DateTime before, int? limit=50})async{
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
            author: m.author,
            attachments: m.attachments,
            readBy: m.readBy,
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
  Stream<List<ConversationSchema>> watchConversations({ required DateTime startDate, int limit = 20}) {
    final box = objectboxInstance.conversationBox;

    final query = box.query().order(ConversationSchema_.updatedAt, flags: Order.descending);
    final buildQuery = query;
    _syncConversations(startDate: startDate,limit: limit); //on recupere ensuit les new data depuis l'api
    return buildQuery.watch(triggerImmediately:true).map((_)=>buildQuery.build().find());
  }

  Future<void> _syncConversations({ required DateTime startDate, int limit = 20}) async {
    final box = objectboxInstance.conversationBox;

    if (await CheckConnectivity.isConnected) {
      try {
        final dio = instanceDio.getDio();
        final queryParams = {
          'limit': limit,
          if (startDate != null) 'before': startDate.toIso8601String(),
        };
        final result = await dio.get('/conversation', queryParameters: queryParams);
        final List data = result.data;

        for (var json in data) {
          final entity = COnversationEntity.fromJson(json);
          final schema = ConversationSchema(
            createdAt: entity.createdAt,
            updatedAt: entity.updatedAt,
            messageCount: entity.messageCount,
            lastActivity: entity.lastActivity,
            recipientId: entity.recipientId,
            recipientName: entity.recipientName,
            recipientReputationScore: entity.recipientReputationScore,
            recipientLevel: entity.recipientLevel,
            acceptTopic: entity.acceptTopic,
          )..serverId = entity.id;
          schema.recipientAvatar = entity.recipientAvatar;
          schema.setting = entity.settings;

          box.put(schema);
        }
      } catch (e) {
        print('Error fetching conversations: $e');
      }
    }
  }

  Future<void> deleteConversation(String conversationId) async {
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

  Stream<List<MessageSchema>> watchMessages(String conversationId, { required DateTime after, int? limit = 20}) {
    final box = objectboxInstance.messageBox;

    final query = box.query(MessageSchema_.conversation.equals(conversationId))
      ..order(MessageSchema_.createdAt, flags: Order.descending);

   // _syncMessages(conversationId,after:after);
    return query.watch(triggerImmediately: true).map((_)=>query.build().find());
  }
  Future<void> _syncMessages(String conversationId, { required DateTime after, int? limit = 20}) async {
    final box = objectboxInstance.messageBox;

    if (await CheckConnectivity.isConnected) {
      try {
        final dio = instanceDio.getDio();
        final queryParams = {
          'limit': limit,
          'conversationId': conversationId,
          if (after != null) 'after': after.toIso8601String(),
        };
        final result = await dio.get('/caht/user/conversations/pending_message', queryParameters: queryParams);
        final List data = result.data;

        for (var json in data) {
          final entity = MessageEntity.fromJson(json);
          final schema = MessageSchema.fromEntity(entity);

          box.put(schema);
        }
      } catch (e) {
        print(' Error fetching messages: $e');
      }
    }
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
    final messageBox = objectboxInstance.messageBox;
    final connected = await CheckConnectivity.isConnected;

    final message = MessageSchema(
      conversation: conversationId??null,
      content: content,
      receiverId: receiverId ??null,
      type: type,
      replyTo:replyTo??replyTo,
     localStatus: connected ? EntitiesStatus.SEND as String : EntitiesStatus.PENDING as String,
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

  /// ---- RECONNEXION ----
  Future<void> handleNetworkReconnect() async {
    final box = objectboxInstance.messageBox;

    final pending = box.query(MessageSchema_.localStatus.equals(EntitiesStatus.PENDING as String)).build().find();
    final toDelete = box.query(MessageSchema_.localStatus.equals(EntitiesStatus.DELETEPENDING as String)).build().find();
    final toRead = box.query(MessageSchema_.localStatus.equals(EntitiesStatus.READPENDING as String)).build().find();
    final toUpdate = box.query(MessageSchema_.localStatus.equals(EntitiesStatus.UPDATEPENDING as String)).build().find();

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
    objectboxInstance.messageBox.removeAll();
    objectboxInstance.conversationBox.removeAll();
  }

  @override
  Future<void> syncNewMessages() async {
    await handleNetworkReconnect();
  }

  void _listenIncomingMessages(){
    socket.on('message:new', (data)  {
      print(' Nouveau message reçu : $data');
      AppSharedPreference.saveLastMessageDate(lastDate: DateTime.now() as String);
      final entity = MessageEntity.fromJson(data);
      try {
        final msg = MessageSchema.fromEntity(entity);
        // Sauvegarde locale
        var exist = objectboxInstance.messageBox.query(MessageSchema_.serverId.equals(msg.serverId??'')).build().findFirst();
        if(exist!=null){
          exist = msg;
          objectboxInstance.messageBox.put(exist);
        }else{
          objectboxInstance.messageBox.put(msg);
          _messageStreamController.add(msg);
        }
      } catch (e) {
        print(' Erreur parsing message entrant : $e');
      }
    });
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

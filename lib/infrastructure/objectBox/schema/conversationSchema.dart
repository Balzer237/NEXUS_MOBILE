
import 'dart:convert';

import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:nexus_mobile1/domain/entities/conversation.entity.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/MessageSchema.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class ConversationSchema{
  @Id()
  int id=0;

  String localStatus = EntitiesStatus.PENDING as String;
  String? serverId;
  String? storeSettings;
  int messageCount;
  DateTime lastActivity;
  String recipientId;
  String recipientName;
  MessageSchema? lastMessage;
  DateTime? lastReadAt;
  String recipientAvatar;
  int recipientReputationScore;
  String recipientLevel;
  DateTime createdAt;
  DateTime updatedAt;

  Settings get setting=> Settings.fromJson(jsonDecode(storeSettings!)) ;
  set setting(Settings value)=> storeSettings = jsonEncode(value.toJson());

  ConversationSchema({
   this.storeSettings,
    required this.createdAt,
    required this.updatedAt,
  required this.messageCount,
  required this.lastActivity,
  required this.recipientId,
  required this.recipientName,
  required this.recipientAvatar,
  required this.recipientReputationScore,
  required this.recipientLevel,
  });
}
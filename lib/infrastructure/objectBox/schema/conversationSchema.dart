
import 'dart:convert';

import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:nexus_mobile1/domain/entities/conversation.entity.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/MediaSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/MessageSchema.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class ConversationSchema{
  @Id()
  int id=0;

  String localStatus = EntitiesStatus.PENDING as String;
  String? serverId;
  String? storeSettings;
  bool acceptTopic;
  int messageCount;

  @Property(type: PropertyType.date)
  DateTime lastActivity;

  String recipientId;
  String recipientName;

  ToOne<MessageSchema> lastMessage = ToOne();

  @Property(type: PropertyType.date)
  DateTime? lastReadAt;
  String? storagerecipientAvatar;
  int recipientReputationScore;
  String recipientLevel;

  @Property(type: PropertyType.date)
  DateTime createdAt;

  @Property(type: PropertyType.date)
  DateTime updatedAt;

  Avatar get recipientAvatar=> Avatar.fromJson(jsonDecode(storagerecipientAvatar!)) ;
  set recipientAvatar(Avatar value)=> storagerecipientAvatar = jsonEncode(value.toJson());

  Settings get setting=> Settings.fromJson(jsonDecode(storeSettings!)) ;
  set setting(Settings value)=> storeSettings = jsonEncode(value.toJson());

  ConversationSchema({
    required this.acceptTopic,

    required this.createdAt,
    required this.updatedAt,
  required this.messageCount,
  required this.lastActivity,
  required this.recipientId,
  required this.recipientName,
  required this.recipientReputationScore,
  required this.recipientLevel,
  });
}
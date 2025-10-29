
import 'dart:convert';

import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:nexus_mobile1/domain/entities/conversation.entity.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/MessageSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/avatarSchema.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class ConversationSchema{
  @Id()
  int id=0;

  String localStatus ;
  String? serverId;

  bool acceptTopic;
  int messageCount;

  @Property(type: PropertyType.date)
  DateTime lastActivity;

  String recipientId;
  String recipientName;

  ToOne<MessageSchema> lastMessage = ToOne();

  @Property(type: PropertyType.date)
  DateTime? lastReadAt;

  ToOne<AvatarSchema> recipientAvatar = ToOne();

  int recipientReputationScore;
  String recipientLevel;
bool allowInvites;
  @Property(type: PropertyType.date)
  DateTime createdAt;

  @Property(type: PropertyType.date)
  DateTime updatedAt;

  ConversationSchema({
    required this.localStatus,
    required this.acceptTopic,
  required this.allowInvites,
    required this.createdAt,
     this.serverId,
    required this.updatedAt,
  required this.messageCount,
  required this.lastActivity,
  required this.recipientId,
  required this.recipientName,
  required this.recipientReputationScore,
  required this.recipientLevel,
  });

  factory ConversationSchema.fromEntity(COnversationEntity entity){
    final conversation =ConversationSchema(
        localStatus: "${EntitiesStatus.SEND}",
        acceptTopic: entity.acceptTopic,
        allowInvites: entity.allowInvites,
        createdAt: entity.createdAt,
        updatedAt:  entity.updatedAt,
        messageCount: entity.messageCount,
        lastActivity: entity.lastActivity,
        recipientId: entity.recipientId,
        recipientName: entity.recipientName,
        recipientReputationScore:entity.recipientReputation_score,
        recipientLevel: entity.recipientLevel,
        serverId: entity.id

    );
    if(entity.recipientAvatar!=null)conversation.recipientAvatar.target = AvatarSchema.fromEntity(entity.recipientAvatar!);
    return conversation;

  }
}
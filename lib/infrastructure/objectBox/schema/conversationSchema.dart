
import 'dart:convert';

import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:nexus_mobile1/domain/entities/conversation.entity.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class ConversationSchema{
  @Id()
  int id=0;

  EntitiesStatus localStatus = EntitiesStatus.PENDING;
  String? serverId;
  String? storeSettings;
  int messageCount;
  DateTime lastActivity;
  String recipientId;
  String recipientName;
  String recipientAvatar;
  int recipientReputationScore;
  String recipientLevel;

  Settings get setting=> Settings.fromJson(jsonDecode(storeSettings!)) ;
  set setting(Settings value)=> storeSettings = jsonEncode(value.toJson());

  ConversationSchema({
   this.storeSettings,
  required this.messageCount,
  required this.lastActivity,
  required this.recipientId,
  required this.recipientName,
  required this.recipientAvatar,
  required this.recipientReputationScore,
  required this.recipientLevel,
  });
}
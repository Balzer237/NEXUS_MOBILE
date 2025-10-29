// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

import 'package:nexus_mobile1/domain/entities/avatar.entity.dart';

class COnversationEntity {
  String id;
  bool allowInvites;
 int messageCount;
  DateTime lastActivity;
  String recipientId;
  String recipientName;
  AvatarEntity? recipientAvatar;
  int recipientReputation_score;
  String recipientLevel;
  bool acceptTopic;
  DateTime createdAt;
  DateTime updatedAt;


 COnversationEntity({
  required this.id,
   required this.createdAt,
   required this.updatedAt,
   required this.acceptTopic,
   required this.lastActivity,
   required this.recipientAvatar,
   required this.allowInvites,
   required this.messageCount,
   required this.recipientId,
   required this.recipientLevel,
   required this.recipientName,
   required this.recipientReputation_score,
});

  factory COnversationEntity.fromJson(Map<String, dynamic> json) {
   return  COnversationEntity(
     id: json["id"],
     updatedAt:DateTime.parse(json["updatedAt"]),
     createdAt:DateTime.parse(json["createdAt"]),
       acceptTopic:json["acceptTopic"] ?? false,
     recipientAvatar:json["recipientAvatar"]!=null? AvatarEntity.fromJson(json["recipientAvatar"]):null,
     allowInvites: json["allowInvites"]??false,
     lastActivity: DateTime.parse(json["lastActivity"]),
     messageCount: json["messageCount"],
     recipientName: json["recipientName"],
     recipientId: json["recipientId"],
     recipientLevel: json["recipientLevel"],
     recipientReputation_score: json['recipientReputation_score'],
   );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "createdAt":createdAt,
    "updatedAt":updatedAt,
    "acceptTopic":acceptTopic,
    "allowInvites":allowInvites,
    "messageCount": messageCount,
    "lastActivity": lastActivity.toIso8601String(),
    "recipientId": recipientId,
    "recipientName": recipientName,
    "recipientAvatar": recipientAvatar?.toJson(),
    "recipientReputation_score": recipientReputation_score,
    "recipientLevel": recipientLevel,
  };
}

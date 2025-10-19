// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

COnversationEntity welcomeFromJson(String str) => COnversationEntity.fromJson(json.decode(str));

String welcomeToJson(COnversationEntity data) => json.encode(data.toJson());

class COnversationEntity {
  String id;
  Settings settings;
  int messageCount;
  DateTime lastActivity;
  String recipientId;
  String recipientName;
  String recipientAvatar;
  int recipientReputationScore;
  String recipientLevel;
  DateTime createdAt;
  DateTime updatedAt;

  COnversationEntity({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.settings,
    required this.messageCount,
    required this.lastActivity,
    required this.recipientId,
    required this.recipientName,
    required this.recipientAvatar,
    required this.recipientReputationScore,
    required this.recipientLevel,
  });

  factory COnversationEntity.fromJson(Map<String, dynamic> json) => COnversationEntity(
    id: json["_id"],
    settings: Settings.fromJson(json["settings"]),
    messageCount: json["messageCount"],
    lastActivity: DateTime.parse(json["lastActivity"]),
    recipientId: json["recipientId"],
    recipientName: json["recipientName"],
    recipientAvatar: json["recipientAvatar"],
    recipientReputationScore: json["recipientReputation_score"],
    recipientLevel: json["recipientLevel"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "settings": settings.toJson(),
    "messageCount": messageCount,
    "lastActivity": lastActivity.toIso8601String(),
    "recipientId": recipientId,
    "recipientName": recipientName,
    "recipientAvatar": recipientAvatar,
    "recipientReputation_score": recipientReputationScore,
    "recipientLevel": recipientLevel,
  };
}

class Settings {
  bool isPublic;
  bool allowInvites;
  String id;

  Settings({
    required this.isPublic,
    required this.allowInvites,
    required this.id,
  });

  factory Settings.fromJson(Map<String, dynamic> json) => Settings(
    isPublic: json["isPublic"],
    allowInvites: json["allowInvites"],
    id: json["_id"],
  );

  Map<String, dynamic> toJson() => {
    "isPublic": isPublic,
    "allowInvites": allowInvites,
    "_id": id,
  };
}

// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

COnversationEntity welcomeFromJson(String str) => COnversationEntity.fromJson(json.decode(str));

String welcomeToJson(COnversationEntity data) => json.encode(data.toJson());

class COnversationEntity {
  String id;
  Settings settings;
  bool acceptTopic;
  int messageCount;
  DateTime lastActivity;
  String recipientId;
  String recipientName;
  Avatar recipientAvatar;
  int recipientReputationScore;
  String recipientLevel;
  DateTime createdAt;
  DateTime updatedAt;

  COnversationEntity({
    required this.id,
    required this.acceptTopic,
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
      acceptTopic:json['acceptTopic'],
    settings: Settings.fromJson(json["settings"]),
    messageCount: json["messageCount"],
    lastActivity: DateTime.parse(json["lastActivity"]),
    recipientId: json["recipientId"],
    recipientName: json["recipientName"],
    recipientAvatar: Avatar.fromJson(json["recipientAvatar"]),
    recipientReputationScore: json["recipientReputation_score"],
    recipientLevel: json["recipientLevel"],
    createdAt: json['createdAt'],
    updatedAt: json['updatedAt'],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "acceptTopic":acceptTopic,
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
  bool allowInvites;
  String id;

  Settings({
    required this.allowInvites,
    required this.id,
  });

  factory Settings.fromJson(Map<String, dynamic> json) => Settings(
    allowInvites: json["allowInvites"],
    id: json["_id"],
  );

  Map<String, dynamic> toJson() => {
    "allowInvites": allowInvites,
    "_id": id,
  };
}

class Avatar{

  String filename;
  String type;
  String originalName;
  String size;
  String storagePath;
  String format;

  Avatar({
    required this.type,
    required this.filename,
    required this.format,
    required this.originalName,
    required this.size,
    required this.storagePath
  });

  factory Avatar.fromJson(Map<String,dynamic> json)=>Avatar(type: json['type'],
      filename: json["filename"],
      format: json['format'],
      originalName: json["originalName"],
      size: json['size'],
      storagePath: json["storagePath"]);

  Map<String, dynamic> toJson ()=>{
    'filename':filename,
    'format':format,
    'originalName':originalName,
    'size':size,
    'storagePath':storagePath
  };

}

// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

import 'package:nexus_mobile1/domain/entities/topic.entity.dart';
import 'package:nexus_mobile1/domain/entities/userEntity.dart';

MessageEntity welcomeFromJson(String str) => MessageEntity.fromJson(json.decode(str));

String welcomeToJson(MessageEntity data) => json.encode(data.toJson());

class MessageEntity {
  String id;
  String? conversation;

  String? receiver;
  String content;
  String type;
  String? topicId;
  UserEntity author;
  List<dynamic> reactions;
  List<dynamic> attachments;
  List<String>? isDeleteFor;
  String status;
  List<dynamic> readBy;
  DateTime createdAt;
  DateTime updatedAt;

  MessageEntity({
    required this.id,
     this.conversation,
    this.isDeleteFor,
    required this.content,
    required this.type,
    required this.author,
    required this.reactions,
    required this.attachments,
    required this.status,
     required this.readBy,
    this.receiver,
    required this.createdAt,
    required this.updatedAt,
    this.topicId
  });

  factory MessageEntity.fromJson(Map<String, dynamic> json) => MessageEntity(
    id: json["id"],
    conversation: json["conversationId"],
    topicId: json['topicId'],
    content: json["content"],
    isDeleteFor:List<String>.from(json['isDeleteFor']),
    type: json["type"],
    receiver:json['receiver'],
    author: UserEntity.fromJson(json["author"]),
    reactions:List<dynamic>.from(json["reactions"]) ?? [],
    attachments:List<dynamic>.from(json["attachments"]) ?? [],
    status: json["status"],
    readBy:List<String>.from(json["readBy"])??[],
    createdAt: DateTime.parse(json["createdAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "conversation": conversation,
    "isDeleteFor":isDeleteFor,
    "receiver":receiver,
    "content": content,
    "type": type,
    "author": author,
    "reactions":reactions,
    "attachments":attachments,
    "status": status,
    "readBy": readBy,
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
  };
}


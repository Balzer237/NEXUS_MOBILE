// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

MessageEntity welcomeFromJson(String str) => MessageEntity.fromJson(json.decode(str));

String welcomeToJson(MessageEntity data) => json.encode(data.toJson());

class MessageEntity {
  String id;
  String conversation;
  String content;
  String type;
  String author;
  List<dynamic> reactions;
  List<dynamic> attachments;
  String status;
  List<dynamic> readBy;
  DateTime createdAt;
  DateTime updatedAt;

  MessageEntity({
    required this.id,
    required this.conversation,
    required this.content,
    required this.type,
    required this.author,
    required this.reactions,
    required this.attachments,
    required this.status,
    required this.readBy,
    required this.createdAt,
    required this.updatedAt,
  });

  factory MessageEntity.fromJson(Map<String, dynamic> json) => MessageEntity(
    id: json["id"],
    conversation: json["conversation"],
    content: json["content"],
    type: json["type"],
    author: json["author"],
    reactions: List<dynamic>.from(json["reactions"].map((x) => x)),
    attachments: List<dynamic>.from(json["attachments"].map((x) => x)),
    status: json["status"],
    readBy: List<dynamic>.from(json["readBy"].map((x) => x)),
    createdAt: DateTime.parse(json["createdAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "conversation": conversation,
    "content": content,
    "type": type,
    "author": author,
    "reactions": List<dynamic>.from(reactions.map((x) => x)),
    "attachments": List<dynamic>.from(attachments.map((x) => x)),
    "status": status,
    "readBy": List<dynamic>.from(readBy.map((x) => x)),
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
  };
}

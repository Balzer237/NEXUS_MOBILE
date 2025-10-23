// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

CommentEntity welcomeFromJson(String str) => CommentEntity.fromJson(json.decode(str));

String welcomeToJson(CommentEntity data) => json.encode(data.toJson());

class CommentEntity {
  String id;
  String type;
  String content;
  String author;
  bool isVisible;
  String projectId;
  DateTime createAt;
  int likeCount;
  int replyCount;
  bool isSolution;
  CommentEntity? parentComment;

  CommentEntity({
    this.parentComment,
    required this.id,
    required this.type,
    required this.content,
    required this.author,
    required this.isVisible,
    required this.projectId,
    required this.createAt,
    required this.likeCount,
    required this.isSolution,
    required this.replyCount,
  });

  factory CommentEntity.fromJson(Map<String, dynamic> json) => CommentEntity(
    id: json["id"],
    type: json["type"],
    parentComment :json['parentComment'],
    content: json["content"],
    author: json["author"],
    isVisible: json["isVisible"],
    projectId: json["projectId"],
    createAt: DateTime.parse(json["createAt"]),
    likeCount:json["likeCount"],
    isSolution: json['isSolution'],
      replyCount: json['replyCount']
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "content": content,
    "author": author,
    "isVisible": isVisible,
    "projectId": projectId,
    "createAt": createAt.toIso8601String(),
     "likeCount":likeCount,
   "replyCount":replyCount,
   "isSolution":isSolution,
  };
}



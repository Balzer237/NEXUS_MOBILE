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
  Metric metric;

  CommentEntity({
    required this.id,
    required this.type,
    required this.content,
    required this.author,
    required this.isVisible,
    required this.projectId,
    required this.createAt,
    required this.metric,
  });

  factory CommentEntity.fromJson(Map<String, dynamic> json) => CommentEntity(
    id: json["id"],
    type: json["type"],
    content: json["content"],
    author: json["author"],
    isVisible: json["isVisible"],
    projectId: json["projectId"],
    createAt: DateTime.parse(json["createAt"]),
    metric: Metric.fromJson(json["metric"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "content": content,
    "author": author,
    "isVisible": isVisible,
    "projectId": projectId,
    "createAt": createAt.toIso8601String(),
    "metric": metric.toJson(),
  };
}


class Metric {
  int likeCount;
  int replyCount;
  bool isSolution;

  Metric({
    required this.likeCount,
    required this.replyCount,
    required this.isSolution,
  });

  factory Metric.fromJson(Map<String, dynamic> json) => Metric(
    likeCount: json["likeCount"],
    replyCount: json["replyCount"],
    isSolution: json["isSolution"],
  );

  Map<String, dynamic> toJson() => {
    "likeCount": likeCount,
    "replyCount": replyCount,
    "isSolution": isSolution,
  };
}

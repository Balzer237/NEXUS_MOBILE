import 'dart:convert';

import 'package:nexus_mobile1/domain/entities/project.entity.dart';
import 'package:nexus_mobile1/domain/entities/userEntity.dart';
import 'package:objectbox/objectbox.dart';

ChapitreEntity welcomeFromJson(String str) => ChapitreEntity.fromJson(json.decode(str));

String welcomeToJson(ChapitreEntity data) => json.encode(data.toJson());

class ChapitreEntity {
  String id;
  String description;
  String title;
  int mediaCount;
  ProjectEntity project;
  UserEntity participant;
  int order;
  String status;
  DateTime updateAt;
  DateTime createAt;
  DateTime publichedAt;
  int commentCount;
  int likeCount;
  int shareCount;
  int viewCount;

  ChapitreEntity({
    required this.id,
    required this.description,
    required this.title,
    required this.mediaCount,
    required this.project,
    required this.participant,
     required this.order,
    required this.status,
    required this.updateAt,
    required this.createAt,
    required this.publichedAt,
    required  this.commentCount,
    required  this.likeCount,
    required  this.shareCount,
    required this.viewCount,
  });

  factory ChapitreEntity.fromJson(Map<String, dynamic> json) => ChapitreEntity(
    id: json["id"],
    description: json["description"],
    title: json["title"],
    mediaCount: json["MediaCount"],
    project: json["project"],
      participant: json["participant"],
    order: json["order"],
    status: json["status"],
    updateAt: DateTime.parse(json["updateAt"]),
    createAt: DateTime.parse(json["createAt"]),
    publichedAt: DateTime.parse(json["publichedAt"]),
      commentCount:json['commentCount'],
      likeCount:json['likeCount'],
     shareCount:json['shareCount'],
    viewCount:json['viewCount']

  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "description": description,
    "title": title,
    "MediaCount": mediaCount,
    "project": project,
    "participant": participant,
    "order": order,
    "status": status,
    "updateAt": updateAt.toIso8601String(),
    "createAt": createAt.toIso8601String(),
    "publichedAt": publichedAt.toIso8601String(),
    "commentCount":commentCount,
    "likeCount":likeCount,
    "shareCount":shareCount,
    "viewCount":viewCount
  };
}

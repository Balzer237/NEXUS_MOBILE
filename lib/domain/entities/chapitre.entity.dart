// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

ChapitreEntity welcomeFromJson(String str) => ChapitreEntity.fromJson(json.decode(str));

String welcomeToJson(ChapitreEntity data) => json.encode(data.toJson());

class ChapitreEntity {
  String id;
  String description;
  String title;
  int mediaCount;
  String project;
  String userId;
  Organization organization;
  String status;
  DateTime updateAt;
  DateTime createAt;
  DateTime publichedAt;
  Statistique statistique;

  ChapitreEntity({
    required this.id,
    required this.description,
    required this.title,
    required this.mediaCount,
    required this.project,
    required this.userId,
    required this.organization,
    required this.status,
    required this.updateAt,
    required this.createAt,
    required this.publichedAt,
    required this.statistique,
  });

  factory ChapitreEntity.fromJson(Map<String, dynamic> json) => ChapitreEntity(
    id: json["id"],
    description: json["description"],
    title: json["title"],
    mediaCount: json["MediaCount"],
    project: json["project"],
    userId: json["userId"],
    organization: Organization.fromJson(json["organization"]),
    status: json["status"],
    updateAt: DateTime.parse(json["updateAt"]),
    createAt: DateTime.parse(json["createAt"]),
    publichedAt: DateTime.parse(json["publichedAt"]),
    statistique: Statistique.fromJson(json["statistique"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "description": description,
    "title": title,
    "MediaCount": mediaCount,
    "project": project,
    "userId": userId,
    "organization": organization.toJson(),
    "status": status,
    "updateAt": updateAt.toIso8601String(),
    "createAt": createAt.toIso8601String(),
    "publichedAt": publichedAt.toIso8601String(),
    "statistique": statistique.toJson(),
  };
}

class Organization {
  int order;

  Organization({
    required this.order,
  });

  factory Organization.fromJson(Map<String, dynamic> json) => Organization(
    order: json["order"],
  );

  Map<String, dynamic> toJson() => {
    "order": order,
  };
}

class Statistique {
  int commentCount;
  int likeCount;
  int shareCount;
  int viewCount;

  Statistique({
    required this.commentCount,
    required this.likeCount,
    required this.shareCount,
    required this.viewCount,
  });

  factory Statistique.fromJson(Map<String, dynamic> json) => Statistique(
    commentCount: json["commentCount"],
    likeCount: json["likeCount"],
    shareCount: json["shareCount"],
    viewCount: json["viewCount"],
  );

  Map<String, dynamic> toJson() => {
    "commentCount": commentCount,
    "likeCount": likeCount,
    "shareCount": shareCount,
    "viewCount": viewCount,
  };
}

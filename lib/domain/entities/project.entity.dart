// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

import 'package:nexus_mobile1/domain/entities/media.entity.dart';

ProjectEntity welcomeFromJson(String str) => ProjectEntity.fromJson(json.decode(str));

String welcomeToJson(ProjectEntity data) => json.encode(data.toJson());

class ProjectEntity {
  String id;
  String title;
  String description;
  String author;
  String visibility;
  String univer;
  String dificulty;
  String status;
  late MediaEntity? baniere;
  int chapterCount;
  int? completionRate;
  late int? gallery;
  DateTime createAt;
  DateTime updateAt;
  dynamic completAt;
  bool isLiked;

  int allowedCollabararo;

  int commentCount;
  int likeCount;
  int shareCount;
  int viewCount;

  ProjectEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.author,
    required this.visibility,
    required this.univer,
    required this.dificulty,
    required this.status,
    required this.baniere,
    required this.chapterCount,
     this.completionRate,
     this.gallery,
    required this.createAt,
    required this.updateAt,
    required this.completAt,
    required this.isLiked,

    required this.allowedCollabararo,

    required this.commentCount,
    required this.likeCount,
    required this.shareCount,
    required this.viewCount,
  });

  factory ProjectEntity.fromJson(Map<String, dynamic> json) => ProjectEntity(
    id: json["id"],
    title: json["title"],
    description: json["description"],
    author: json["Author"],
    visibility: json["visibility"],
    univer: json["univer"],
    dificulty: json["dificulty"],
    status: json["status"],
    baniere: json["baniere"]?MediaEntity.fromJson(json["baniere"]):null,
    chapterCount: json["chapterCount"],
    completionRate: json["completionRate"]?json["completionRate"]:null,
    gallery: json["gallery"],
    createAt: DateTime.parse(json["createAt"]),
    updateAt: DateTime.parse(json["updateAt"]),
    completAt: json["completAt"],
   isLiked: json["isLiked"],

    allowedCollabararo:json["allowedCollabararo"],

    commentCount:json['commentCount'],
     likeCount:json['likeCount'],
    shareCount:json['shareCount'],
    viewCount:json['shareCount'],


  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "description": description,
    "Author": author,
    "visibility": visibility,
    "univer": univer,
    "dificulty": dificulty,
    "status": status,
    "baniere": baniere?.toJson(),
   "chapterCount": chapterCount,
    "completionRate": completionRate,
    "gallery": gallery,
    "createAt": createAt.toIso8601String(),
    "updateAt": updateAt.toIso8601String(),
    "completAt": completAt,
    "isLiked": isLiked,

    "allowedCollabararo":allowedCollabararo,

    "commentCount":commentCount,
    "likeCount":likeCount,
    "shareCount":shareCount,
    "viewCount":viewCount,
  };
}

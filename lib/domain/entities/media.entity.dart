// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

MediaEntity welcomeFromJson(String str) => MediaEntity.fromJson(json.decode(str));

String welcomeToJson(MediaEntity data) => json.encode(data.toJson());

class MediaEntity {
  String id;
  String chapterId;
  String project;
  String uploadedBy;
  String filename;
  String originalName;
  String title;
  String description;
  String type;
  int size;
  String storagePath;
  String format;
  DateTime createAt;
  DateTime updateAt;

  MediaEntity({
    required this.id,
    required this.chapterId,
    required this.project,
    required this.uploadedBy,
    required this.filename,
    required this.originalName,
    required this.title,
    required this.description,
    required this.type,
    required this.size,
    required this.storagePath,
    required this.format,
    required this.createAt,
    required this.updateAt,
  });

  factory MediaEntity.fromJson(Map<String, dynamic> json) => MediaEntity(
    id: json["id"],
    chapterId: json["chapterId"],
    project: json["project"],
    uploadedBy: json["uploadedBy"],
    filename: json["filename"],
    originalName: json["originalName"],
    title: json["title"],
    description: json["description"],
    type: json["type"],
    size: json["size"],
    storagePath: json["storagePath"],
    format: json["format"],
    createAt: DateTime.parse(json["createAt"]),
    updateAt: DateTime.parse(json["updateAt"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "chapterId": chapterId,
    "project": project,
    "uploadedBy": uploadedBy,
    "filename": filename,
    "originalName": originalName,
    "title": title,
    "description": description,
    "type": type,
    "size": size,
    "storagePath": storagePath,
    "format": format,
    "createAt": createAt.toIso8601String(),
    "updateAt": updateAt.toIso8601String(),
  };
}

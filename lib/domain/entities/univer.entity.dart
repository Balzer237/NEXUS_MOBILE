// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

import 'package:nexus_mobile1/domain/entities/media.entity.dart';
import 'package:nexus_mobile1/domain/entities/participant.entity.dart';

UniverEntity welcomeFromJson(String str) => UniverEntity.fromJson(json.decode(str));

String welcomeToJson(UniverEntity data) => json.encode(data.toJson());

class UniverEntity {
  String id;
  String name;
  String description;
   MediaEntity logo;
   MediaEntity baner;
  String status;
  String visibility;
  int numberOfMember;
  int numberOfProject;
  int numberOfModerator;
  int numberOfExpert;
  int mediaCount;
  String createdBy;
  DateTime lastActivityAt;
  DateTime createdAt;
  DateTime updateAt;

  String  expertiseLevelREquired;
   String codeOfConduct;

  UniverEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.logo,
    required this.baner,
    required this.status,
    required this.visibility,
    required this.numberOfMember,
    required this.numberOfProject,
    required this.numberOfModerator,
    required this.numberOfExpert,
    required this.mediaCount,
    required this.createdBy,
    required this.expertiseLevelREquired,
    required this.codeOfConduct,
    required this.lastActivityAt,
    required this.createdAt,
    required this.updateAt,
  });

  factory UniverEntity.fromJson(Map<String, dynamic> json) => UniverEntity(
    id: json["id"],
    name: json["name"],
    description: json["description"],
    logo: MediaEntity.fromJson(json["logo"]),
    baner: MediaEntity.fromJson(json["baner"]),
    status: json["status"],
    visibility: json["visibility"],
    codeOfConduct:json['codeOfConduct']?json['codeOfConduct']:'',
    expertiseLevelREquired:json["expertiseLevelREquired"]?json["expertiseLevelREquired"]:Level.NOVICE as String,
    createdBy: json["createdBy"],
    lastActivityAt: DateTime.parse(json["lastActivityAt"]),
    createdAt: DateTime.parse(json["createdAt"]),
    updateAt: DateTime.parse(json["updateAt"]),
    numberOfMember: json['numberOfMember'],
    numberOfProject: json['numberOfProject'],
    numberOfModerator: json['numberOfModerator'],
    numberOfExpert: json['numberOfExpert'],
    mediaCount: json['mediaCount'],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "description": description,
    "logo": logo.toJson(),
    "baner": baner.toJson(),
    "status": status,
    "visibility": visibility,
    "createdBy": createdBy,
    "lastActivityAt": lastActivityAt.toIso8601String(),
    "createdAt": createdAt.toIso8601String(),
    "updateAt": updateAt.toIso8601String(),
    "expertiseLevelREquired":expertiseLevelREquired,
    "codeOfConduct":codeOfConduct,
    "numberOfMember":numberOfMember,
    "numberOfProject":numberOfProject,
    "numberOfModerator":numberOfModerator,
    "numberOfExpert":numberOfExpert,
    "mediaCount":mediaCount,
  };
}
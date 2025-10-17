// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

import 'package:nexus_mobile1/domain/entities/media.entity.dart';

UniverEntity welcomeFromJson(String str) => UniverEntity.fromJson(json.decode(str));

String welcomeToJson(UniverEntity data) => json.encode(data.toJson());

class UniverEntity {
  String id;
  String name;
  String description;
  late MediaEntity logo;
  late MediaEntity baner;
  String status;
  String visibility;
  State state;
  String createdBy;
  Rules rules;
  DateTime lastActivityAt;
  DateTime createdAt;
  DateTime updateAt;

  UniverEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.logo,
    required this.baner,
    required this.status,
    required this.visibility,
    required this.state,
    required this.createdBy,
    required this.rules,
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
    state: State.fromJson(json["state"]),
    createdBy: json["createdBy"],
    rules: Rules.fromJson(json["rules"]),
    lastActivityAt: DateTime.parse(json["lastActivityAt"]),
    createdAt: DateTime.parse(json["createdAt"]),
    updateAt: DateTime.parse(json["updateAt"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "description": description,
    "logo": logo.toJson(),
    "baner": baner.toJson(),
    "status": status,
    "visibility": visibility,
    "state": state.toJson(),
    "createdBy": createdBy,
    "rules": rules.toJson(),
    "lastActivityAt": lastActivityAt.toIso8601String(),
    "createdAt": createdAt.toIso8601String(),
    "updateAt": updateAt.toIso8601String(),
  };
}

class Rules {
  late String  expertiseLevelREquired;
  late String MediaEntity;

  Rules({
    required this.expertiseLevelREquired,
    required this.MediaEntity
  });

  factory Rules.fromJson(Map<String, dynamic> json) => Rules(
    expertiseLevelREquired: json["expertiseLevelREquired"]?? null,
      MediaEntity:json['MediaEntity']??null,
  );

  Map<String, dynamic> toJson() => {
    "expertiseLevelREquired": expertiseLevelREquired,
  };
}

class State {
  int numberOfMember;
  int numberOfProject;
  int numberOfModerator;
  int numberOfExpert;
  int mediaCount;

  State({
    required this.numberOfMember,
    required this.numberOfProject,
    required this.numberOfModerator,
    required this.numberOfExpert,
    required this.mediaCount,
  });

  factory State.fromJson(Map<String, dynamic> json) => State(
    numberOfMember: json["numberOfMember"],
    numberOfProject: json["numberOfProject"],
    numberOfModerator: json["numberOfModerator"],
    numberOfExpert: json["numberOfExpert"],
    mediaCount: json["mediaCount"],
  );

  Map<String, dynamic> toJson() => {
    "numberOfMember": numberOfMember,
    "numberOfProject": numberOfProject,
    "numberOfModerator": numberOfModerator,
    "numberOfExpert": numberOfExpert,
    "mediaCount": mediaCount,
  };
}

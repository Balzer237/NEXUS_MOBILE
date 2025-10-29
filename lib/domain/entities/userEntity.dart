
import 'dart:convert';

import 'package:nexus_mobile1/domain/entities/avatar.entity.dart';


enum LevelUser {
  NOVICE ,
ACTIF ,
EXPERT ,
GARDIEN ,
}
 enum NexusUserTitle {
  DORMANT ,
  AWAKENED ,
  SEEKER ,
  BINDER,
  ARCHITEC ,
  GUARDIAN ,
  ASCENDANT ,
  ORIGIN ,
}
 enum StateUser {
  ACTIVE ,
  INACTIVE ,
  SUSPENDED,
  SUPRIMER,
}

UserEntity welcomeFromJson(String str) => UserEntity.fromJson(json.decode(str));

String welcomeToJson(UserEntity data) => json.encode(data.toJson());

class UserEntity {
  String id;
  String username;
  String email;
  AvatarEntity? avatarUrl;
  String state;
   String? bio;
   List<String> skills;
  LevelUser level;
  int univerJointNumber;
  int followerCount;
  int followingCOunt;
  int likeTotalCount;
  int wikiPartisipation;
  int reputationScore;
  int projectsCount;
  int projectActifCount;
  int helpGivenCount;
  DateTime createdAt;
  DateTime updatedAt;
  DateTime lastLogin;

  UserEntity({
    required this.id,
    required this.username,
    required this.email,
     this.avatarUrl,
    required this.state,
    required this.bio,
    required this.skills,
    required this.level,
    required this.univerJointNumber,
    required this.followerCount,
    required this.followingCOunt,
    required this.likeTotalCount,
    required this.wikiPartisipation,
    required this.reputationScore,
    required this.projectsCount,
    required this.projectActifCount,
    required this.helpGivenCount,
    required this.createdAt,
    required this.updatedAt,
    required this.lastLogin,
  });

  factory UserEntity.fromJson(Map<String, dynamic> json) => UserEntity(
    id: json["id"],
    username: json["userName"],
    email: json["email"],
    avatarUrl:json["avatar"]!=null? AvatarEntity.fromJson(json["avatar"]):null,
    state: json["state"],
    bio: json["bio"]!=null? json["bio"]:null,
    skills: List<String>.from(json["skills"].map((x) => x))??[],
    level: LevelUser.values.firstWhere((e)=>e.toString().split('.').last==json["level"],

    ) ,
    univerJointNumber: json["univerJointNumber"],
    followerCount: json["followerCount"],
    followingCOunt: json["followingCOunt"],
    likeTotalCount: json["likeTotalCount"],
    wikiPartisipation: json["wiki_partisipation"],
    reputationScore: json["reputation_score"],
    projectsCount: json["projects_count"],
    projectActifCount: json["projectActif_count"],
    helpGivenCount: json["help_given_count"],
    createdAt: DateTime.parse(json["createdAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
    lastLogin: DateTime.parse(json["last_login"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "userName": username,
    "email": email,
    "avatar": avatarUrl?.toJson(),
    "state": state,
    "bio": bio,
    "skills": List<dynamic>.from(skills.map((x) => x)),
    "level": level.toString().split('.').last,
    "univerJointNumber": univerJointNumber,
    "followerCount": followerCount,
    "followingCOunt": followingCOunt,
    "likeTotalCount": likeTotalCount,
    "wiki_partisipation": wikiPartisipation,
    "reputation_score": reputationScore,
    "projects_count": projectsCount,
    "projectActif_count": projectActifCount,
    "help_given_count": helpGivenCount,
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
    "last_login": lastLogin.toIso8601String(),
  };
}

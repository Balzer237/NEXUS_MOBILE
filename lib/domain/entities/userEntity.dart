// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

UserEntity welcomeFromJson(String str) => UserEntity.fromJson(json.decode(str));

String welcomeToJson(UserEntity data) => json.encode(data.toJson());

class UserEntity {
  String id;
  String username;
  String email;
  String avatarUrl;
  late String password;
  String state;
  late String bio;
  late List<String> skills;
  String level;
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
    required this.avatarUrl,
    required this.password,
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
    username: json["username"],
    email: json["email"],
    avatarUrl: json["avatar_url"]??null,
    password: json["password"],
    state: json["state"],
    bio: json["bio"]??null,
    skills: List<String>.from(json["skills"].map((x) => x))??[],
    level: json["level"],
    univerJointNumber: json["univerJointNumber"],
    followerCount: json["followerCount"],
    followingCOunt: json["followingCOunt"],
    likeTotalCount: json["likeTotalCount"],
    wikiPartisipation: json["wiki_partisipation"],
    reputationScore: json["reputation_score"],
    projectsCount: json["projects_count"],
    projectActifCount: json["projectActif_count"],
    helpGivenCount: json["help_given_count"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    lastLogin: DateTime.parse(json["last_login"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "username": username,
    "email": email,
    "avatar_url": avatarUrl,
    "password": password,
    "state": state,
    "bio": bio,
    "skills": List<dynamic>.from(skills.map((x) => x)),
    "level": level,
    "univerJointNumber": univerJointNumber,
    "followerCount": followerCount,
    "followingCOunt": followingCOunt,
    "likeTotalCount": likeTotalCount,
    "wiki_partisipation": wikiPartisipation,
    "reputation_score": reputationScore,
    "projects_count": projectsCount,
    "projectActif_count": projectActifCount,
    "help_given_count": helpGivenCount,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "last_login": lastLogin.toIso8601String(),
  };
}

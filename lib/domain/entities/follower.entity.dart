// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

FollowerEntity welcomeFromJson(String str) => FollowerEntity.fromJson(json.decode(str));

String welcomeToJson(FollowerEntity data) => json.encode(data.toJson());

class FollowerEntity {
  String id;
  String username;
  String email;
  String state;
  String bio;
  String level;

  FollowerEntity({
    required this.id,
    required this.username,
    required this.email,
    required this.state,
    required this.bio,
    required this.level,
  });

  factory FollowerEntity.fromJson(Map<String, dynamic> json) => FollowerEntity(
    id: json["_id"],
    username: json["username"],
    email: json["email"],
    state: json["state"],
    bio: json["bio"],
    level: json["level"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "username": username,
    "email": email,
    "state": state,
    "bio": bio,
    "level": level,
  };
}

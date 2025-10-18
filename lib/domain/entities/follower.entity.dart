import 'package:flutter/foundation.dart';

class FollowerEntity{
  String id;
  String userName;
  String email;
  String state;
  String? bio='';
  String level;

  FollowerEntity({
    required this.email,
     this.bio,
  required this.id,
  required this.level,
  required this.state,
  required this.userName
});

  factory FollowerEntity.formJson(Map<String, dynamic> json){
    return FollowerEntity(
        email: json['email'],
        id: json['id'],
        level: json['level'],
        state: json['state'],
        userName: json['username'],
        bio:json['bio']?json['bio']:'');
  }

}
import 'dart:convert';

import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:nexus_mobile1/domain/entities/conversation.entity.dart';
import 'package:nexus_mobile1/domain/entities/userEntity.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class UserSchema{

  @Id()
  int id=0;

  String localStatus = EntitiesStatus.PENDING as String;
  String? serverId;

  String username;
  String email;
  String? storageAvatarUrl;
  late String password;
  String state;
  late String? bio;
  late List<String>? skills;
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

  @Property(type: PropertyType.date)
  DateTime createdAt;

  @Property(type: PropertyType.date)
  DateTime updatedAt;

  @Property(type: PropertyType.date)
  DateTime lastLogin;

  Avatar get avatarUrl => Avatar.fromJson(jsonDecode(storageAvatarUrl!));
   set avatarUrl(Avatar value)=>storageAvatarUrl = jsonEncode(value.toJson());

  UserSchema({
    required this.username,
    required this.email,
    required this.password,
    required this.state,
     this.bio,
     this.skills,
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

  factory UserSchema.fromEntity(UserEntity entity){
    return UserSchema(username: entity.username,
        email: entity.email,
        password: entity.password,
        state: entity.state,
        level: entity.level,
        univerJointNumber: entity.univerJointNumber,
        followerCount: entity.followerCount,
        followingCOunt: entity.followingCOunt,
        likeTotalCount: entity.likeTotalCount,
        wikiPartisipation:entity. wikiPartisipation,
        reputationScore: entity.reputationScore,
        projectsCount: entity.projectsCount,
        projectActifCount: entity.projectActifCount,
        helpGivenCount: entity.helpGivenCount,
        createdAt: entity.createdAt,
        updatedAt: entity.updatedAt,
        lastLogin: entity.lastLogin,
        bio: entity.bio,
        skills: entity.skills
    );
  }


}
import 'package:nexus_mobile1/domain/entities/univer.entity.dart';
import 'package:nexus_mobile1/domain/entities/userEntity.dart';

enum ParticipentType {
  MEMBER ,
CONTRIBUTOR ,
EXPERT,
GARDIENT ,
}

enum ParticipantStatus {
  ACTIF ,
BANIE,
}

enum Level {
NOVICE ,
ACTIF,
EXPERT,
GARDIEN ,
}

class ParticipantEntity{
  String id;
  ParticipentType type;
  Level level;
  ParticipantStatus status;

  int reputationPoint;
  DateTime lastActivity;

  int postCount;
  int projectCount;
  int chapterCount;
 int  wikiEditCount;

  UniverEntity univer;
  UserEntity user;
  DateTime createdAt;
  DateTime updatedAt;

  ParticipantEntity({
    required this.id,
    required this.type,
    required this.status,
    required this.level,
    required this.chapterCount,
    required this.createdAt,
    required this.lastActivity,
    required this.postCount,
    required this.projectCount,
    required this.reputationPoint,
    required this.univer,
    required this.updatedAt,
    required this.user,
    required this.wikiEditCount
  });

  factory ParticipantEntity.fromJson(Map<String, dynamic> json) {
    return  ParticipantEntity(
      id: json["id"],
      type: json["type"],
      status: json["status"],
      level: json["level"],
      chapterCount: json["chapterCount"],
      createdAt: json["createdAt"],
      lastActivity: json["lastActivity"],
      postCount: json["postCount"],
      projectCount: json["projectCount"],
      reputationPoint: json["reputationPoint"],
      univer: UniverEntity.fromJson(json["univer"]),
      updatedAt: json["updatedAt"],
      wikiEditCount: json["wikiEditCount"],
      user: UserEntity.fromJson(json["user"]),
    );
  }

}
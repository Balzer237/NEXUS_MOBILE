import 'package:nexus_mobile1/domain/entities/participant.entity.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/univerSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/userSchema.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class ParticipantSchema{

  @Id()
  int id=0;

  String? serverId;
  String type ;
  String level;
  String status;

  int reputationPoint;
  DateTime lastActivity;

  int postCount;
  int projectCount;
  int chapterCount;
  int  wikiEditCount;

  ToOne<UniverSchema> univer = ToOne();
  ToOne<UserSchema> user =ToOne();

  @Property(type: PropertyType.date)
  DateTime createdAt;

  @Property(type: PropertyType.date)
  DateTime updatedAt;

  ParticipantSchema({
    required this.type,
    required this.status,
    required this.level,
    required this.chapterCount,
    required this.createdAt,
    required this.lastActivity,
    required this.postCount,
    required this.projectCount,
    required this.reputationPoint,
    required this.updatedAt,
    required this.wikiEditCount
  });

  factory ParticipantSchema.fromEntity(ParticipantEntity entity) {
    ParticipantSchema  participantSchema=ParticipantSchema(
      type: entity.type as String,
      status: entity.status as String,
      level: entity.level as String,
      chapterCount: entity.chapterCount,
      createdAt:entity.createdAt,
      lastActivity: entity.lastActivity,
      postCount:entity.postCount,
      projectCount: entity.projectCount,
      reputationPoint: entity.reputationPoint,

      updatedAt: entity.updatedAt,
      wikiEditCount: entity.wikiEditCount,
    );
    participantSchema.user.target = UserSchema.fromEntity(entity.user);
    participantSchema.univer.target = UniverSchema.fromEntity(entity.univer);

    return participantSchema;
  }

}
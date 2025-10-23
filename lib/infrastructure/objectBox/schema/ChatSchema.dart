import 'dart:convert';

import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:nexus_mobile1/domain/entities/chapitre.entity.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/projectSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/userSchema.dart';
import 'package:nexus_mobile1/objectbox.g.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class ChapterSchema {

  @Id()
  int id = 0;

  String localStatus = EntitiesStatus.PENDING as String;
  String? serverId;
  String description;
  String title;
  int mediaCount;
  ToOne<ProjectSchema> project =ToOne();
  ToOne<UserSchema> participant = ToOne();
  String status;

  @Property(type: PropertyType.date)
  DateTime updateAt;

  @Property(type: PropertyType.date)
  DateTime createAt;

  @Property(type: PropertyType.date)
  DateTime publichedAt;
  String? storeOrganization;
  int order;
  int commentCount;
  int likeCount;
  int shareCount;
  int viewCount;

  
  
  ChapterSchema({
    required this.order,
    required this.description,
    required this.title,
     required this.mediaCount,
    required this.status,
    required this.updateAt,
    required this.createAt,
    required this.publichedAt,
    required this.commentCount,
    required this.likeCount,
    required this.shareCount,
    required this.viewCount,
  });

  factory ChapterSchema.fromEntity(ChapitreEntity entity){
    final ChapterSchema schema =ChapterSchema(
        order: entity.order,
        description: entity.description,
        title: entity.title,
        status: entity.status,
        updateAt: entity.updateAt,
        createAt: entity.createAt,
        publichedAt: entity.publichedAt,
        commentCount: entity.commentCount,
        likeCount: entity.likeCount,
        shareCount: entity.shareCount,
        viewCount: entity.viewCount,
        mediaCount: entity.mediaCount
    );
    schema.project.target= ProjectSchema.fronEntity(entity.project);
    return schema;
  }
}
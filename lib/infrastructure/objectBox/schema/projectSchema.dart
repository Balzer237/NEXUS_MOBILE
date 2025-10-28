import 'dart:convert';

import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:nexus_mobile1/domain/entities/avatar.entity.dart';
import 'package:nexus_mobile1/domain/entities/conversation.entity.dart';
import 'package:nexus_mobile1/domain/entities/project.entity.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/MediaSchema.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class ProjectSchema{

  @Id()
  int id=0;

  String? serverId;
  String? localStatus = EntitiesStatus.PENDING as String;
  String title;
  String description;
  String author;
  String visibility;
  String univer;
  String dificulty;
  String status;
   String? storageBaniere;
 // List<dynamic>? collaborators;
  String? storeStatistique;
  int chapterCount;
  int completionRate;
  late int gallery;

  @Property(type: PropertyType.date)
  DateTime createAt;

  @Property(type: PropertyType.date)
  DateTime updateAt;

  @Property(type: PropertyType.date)
  DateTime completAt;

  bool isLiked;

  int allowedCollabararo;

  int commentCount;
  int likeCount;
  int shareCount;
  int viewCount;
 AvatarEntity get baniere =>AvatarEntity.fromJson(jsonDecode(storageBaniere!));
  set baniere(AvatarEntity value)=>storageBaniere =jsonEncode(value.toJson());

  ProjectSchema({
    required this.title,
    required this.description,
    required this.author,
    required this.visibility,
    required this.univer,
    required this.dificulty,
      required this.status,
     //this.collaborators,
     this.storeStatistique,
    required this.chapterCount,
    required this.completionRate,
    required this.gallery,
    required this.createAt,
    required this.updateAt,
    required this.completAt,
    required this.isLiked,

    required this.allowedCollabararo,

    required this.commentCount,
    required this.likeCount,
    required this.shareCount,
    required this.viewCount,
  });

  factory ProjectSchema.fronEntity(ProjectEntity entity){
    ProjectSchema schema = ProjectSchema(
        title: entity.title,
        description: entity.description,
        author: entity.author,
        visibility: entity.visibility,
        univer: entity.univer,
        dificulty: entity.dificulty,
        status: entity.status,
        chapterCount: entity.chapterCount,
        completionRate: entity.completionRate??0,
        gallery: entity.gallery??0,
        createAt: entity.createAt,
        updateAt: entity.updateAt,
        completAt: entity.completAt,
        isLiked: entity.isLiked,
        allowedCollabararo: entity.allowedCollabararo,
        commentCount: entity.commentCount,
        likeCount: entity.likeCount,
        shareCount: entity.shareCount,
        viewCount: entity.viewCount);

    return schema;
  }
}
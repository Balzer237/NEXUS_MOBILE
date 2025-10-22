import 'dart:convert';

import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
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
  String? storeSetting;
  bool isLiked;
 Avatar get baniere =>Avatar.fromJson(jsonDecode(storageBaniere!));
  set baniere(Avatar value)=>storageBaniere =jsonEncode(value.toJson());

  Setting get setting=> Setting.fromJson(jsonDecode(storeSetting!)) ;
  set setting(Setting value)=> storeSetting = jsonEncode(value.toJson());

  Statistique get statistique=> Statistique.fromJson(jsonDecode(storeStatistique!)) ;
  set statistique(Statistique value)=> storeStatistique = jsonEncode(value.toJson());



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
     this.storeSetting,
    required this.isLiked,
  });
}
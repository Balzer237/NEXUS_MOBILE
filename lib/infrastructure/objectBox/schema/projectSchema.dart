import 'dart:convert';

import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:nexus_mobile1/domain/entities/project.entity.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/MediaSchema.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class ProjectSchema{

  @Id()
  int id=0;

  String? serverId;
  EntitiesStatus? localStatus = EntitiesStatus.PENDING;
  String title;
  String description;
  String author;
  String visibility;
  String univer;
  String dificulty;
  String status;
  late MediaSchema? baniere;
  List<dynamic>? collaborators;
  String? storeStatistique;
  int chapterCount;
  int completionRate;
  late int gallery;
  DateTime createAt;
  DateTime updateAt;
  dynamic completAt;
  String? storeSetting;
  bool isLiked;

  Setting get setting=> Setting.fromJson(jsonDecode(storeSetting!)) ;
  set setting(Setting value)=> storeSetting = jsonEncode(value.toJson());

  Statistique get statistique=> Statistique.fromJson(jsonDecode(storeStatistique!)) ;
  set statistique(Setting value)=> storeStatistique = jsonEncode(value.toJson());



  ProjectSchema({
    required this.title,
    required this.description,
    required this.author,
    required this.visibility,
    required this.univer,
    required this.dificulty,
      required this.status,
    required this.baniere,
     this.collaborators,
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
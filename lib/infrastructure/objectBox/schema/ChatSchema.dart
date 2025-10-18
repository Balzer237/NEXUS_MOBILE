import 'dart:convert';

import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:nexus_mobile1/domain/entities/chapitre.entity.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class ChapterSchema {

  @Id()
  int id = 0;

  EntitiesStatus localStatus = EntitiesStatus.PENDING;
  String? serverId;
  String description;
  String title;
  int mediaCount;
  String project;
  String userId;
  String status;
  DateTime updateAt;
  DateTime createAt;
  DateTime publichedAt;
  String? storestatistique;
  String? storeOrganization;

  Organization get organization=> Organization.fromJson(jsonDecode(storeOrganization!)) ;
  set organizatio(Organization value)=>storeOrganization = jsonEncode(value.toJson());
  
  Statistique get statistique =>Statistique.fromJson(jsonDecode(storestatistique!));
  set statistique(Statistique value) => storestatistique = jsonEncode(value.toJson());

  
  
  ChapterSchema({
    required this.storestatistique,
    required this.description,
    required this.title,
    required this.mediaCount,
    required this.project,
    required this.userId,
    required this.status,
    required this.updateAt,
    required this.createAt,
    required this.publichedAt,
  });
}
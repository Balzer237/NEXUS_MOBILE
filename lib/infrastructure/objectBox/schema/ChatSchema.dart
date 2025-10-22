import 'dart:convert';

import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:nexus_mobile1/domain/entities/chapitre.entity.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/projectSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/userSchema.dart';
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
  ToOne<UserSchema> userId = ToOne();
  String status;

  @Property(type: PropertyType.date)
  DateTime updateAt;

  @Property(type: PropertyType.date)
  DateTime createAt;

  @Property(type: PropertyType.date)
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
import 'dart:convert';

import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:nexus_mobile1/domain/entities/conversation.entity.dart';
import 'package:nexus_mobile1/domain/entities/univer.entity.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/MediaSchema.dart';
import 'package:objectbox/objectbox.dart';


@Entity()
class UniverSchema{

  @Id()
  int id=0;

  String localStatus = EntitiesStatus.PENDING as String;
  String? serverId;
  String name;
  String description;
  String? storageLogo ;
  String? storageBaner ;
  String status;
  String visibility;

  int numberOfMember;
  int numberOfProject;
  int numberOfModerator;
  int numberOfExpert;
  int mediaCount;

  String createdBy;
  String? storeRules;

  String  expertiseLevelREquired;
  String codeOfConduct;

  @Property(type: PropertyType.date)
  DateTime? lastActivityAt;

  @Property(type: PropertyType.date)
  DateTime createdAt;

  @Property(type: PropertyType.date)
  DateTime updateAt;

  Avatar get baner =>Avatar.fromJson(jsonDecode(storageBaner!));
  set baner(Avatar value)=>storageBaner =jsonEncode(value.toJson());

  Avatar get logo =>Avatar.fromJson(jsonDecode(storageLogo!));
  set logo(Avatar value)=>storageLogo =jsonEncode(value.toJson());




  UniverSchema({
    required this.name,
    required this.description,
    this.storageBaner,
    this.storageLogo,
    required this.status,
    required this.visibility,
    required this.createdBy,
     this.storeRules,
    required this.numberOfMember,
    required this.numberOfProject,
    required this.numberOfModerator,
    required this.numberOfExpert,
    required this.mediaCount,
    required this.codeOfConduct,
    required this.expertiseLevelREquired,
    required this.lastActivityAt,
    required this.createdAt,
    required this.updateAt,
  });


  factory UniverSchema.fromEntity(UniverEntity entity) {
    UniverSchema  univerSchema=UniverSchema(
        name: entity.name,
        description: entity.description,
        status: entity.status,
        visibility: entity.visibility,
        createdBy: entity.createdBy,
        createdAt: entity.createdAt,
        updateAt: entity.updateAt,
      numberOfMember: entity.numberOfMember,
      numberOfProject: entity.numberOfProject,
      numberOfModerator: entity.numberOfModerator,
      numberOfExpert: entity.numberOfExpert,
      mediaCount: entity.mediaCount,
      codeOfConduct: '',
      expertiseLevelREquired: '',
      lastActivityAt: null,);

    return univerSchema;
  }

}
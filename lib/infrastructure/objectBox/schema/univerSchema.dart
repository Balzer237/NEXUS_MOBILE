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
  String storeState
;
  String createdBy;
  String? storeRules;

  @Property(type: PropertyType.date)
  DateTime? lastActivityAt;

  @Property(type: PropertyType.date)
  DateTime createdAt;

  @Property(type: PropertyType.date)
  DateTime updateAt;

  State get statistique=> State.fromJson(jsonDecode(storeState!)) ;
  set statistique(State value)=> storeState = jsonEncode(value.toJson());

  Rules get rules=> Rules.fromJson(jsonDecode(storeRules!)) ;
  set rules(Rules value)=> storeRules = jsonEncode(value.toJson());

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
    required this.storeState,
    required this.createdBy,
     this.storeRules,
     this.lastActivityAt,
    required this.createdAt,
    required this.updateAt,
  });

}
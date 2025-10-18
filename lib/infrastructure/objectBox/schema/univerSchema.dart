import 'dart:convert';

import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:nexus_mobile1/domain/entities/univer.entity.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/MediaSchema.dart';
import 'package:objectbox/objectbox.dart';


@Entity()
class UniverSchema{

  @Id()
  int id=0;

  EntitiesStatus localStatus = EntitiesStatus.PENDING;
  String? serverId;
  String name;
  String description;
  late ToOne<MediaSchema>? logo = ToOne();
  late ToOne<MediaSchema>? baner = ToOne();
  String status;
  String visibility;
  String storeState
;
  String createdBy;
  String? storeRules;
  DateTime? lastActivityAt;
  DateTime createdAt;
  DateTime updateAt;

  State get statistique=> State.fromJson(jsonDecode(storeState!)) ;
  set statistique(State value)=> storeState = jsonEncode(value.toJson());

  Rules get rules=> Rules.fromJson(jsonDecode(storeRules!)) ;
  set rules(Rules value)=> storeRules = jsonEncode(value.toJson());



  UniverSchema({
    required this.name,
    required this.description,
     this.logo,
     this.baner,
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
import 'dart:convert';

import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:nexus_mobile1/domain/entities/comment.entity.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/ChatSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/projectSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/userSchema.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class CommentSchema {
  @Id()
  int id=0;

  String localStatus = EntitiesStatus.PENDING as String;
  String? serverId;

  String type;
  String content;
  ToOne<UserSchema> author = ToOne();
  bool isVisible;
  String? chapterId ;
  String projectId;

  @Property(type: PropertyType.date)
  DateTime createAt;
  String? storeMetric;
  Metric get metric=> Metric.fromJson(jsonDecode(storeMetric!)) ;
  set metric(Metric value)=> storeMetric = jsonEncode(value.toJson());

  CommentSchema({
    required this.type,
    required this.content,
    required this.author,
    required this.isVisible,
    required this.projectId,
    required this.createAt,
     this.storeMetric,
    this.chapterId,
  });
}
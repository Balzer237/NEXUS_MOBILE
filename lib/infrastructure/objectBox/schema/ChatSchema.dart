import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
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
  Object organization;
  String status;
  DateTime updateAt;
  DateTime createAt;
  DateTime publichedAt;
  Object statistique;

  ChapterSchema({
    required this.id,
    required this.description,
    required this.title,
    required this.mediaCount,
    required this.project,
    required this.userId,
    required this.organization,
    required this.status,
    required this.updateAt,
    required this.createAt,
    required this.publichedAt,
    required this.statistique,
  });
}
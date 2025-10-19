import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class MediaSchema{
  @Id()
  int id= 0;

  EntitiesStatus localStatus = EntitiesStatus.PENDING;
  String? serverId;
  String chapterId;
  String project;
  String uploadedBy;
  String filename;
  String originalName;
  String title;
  String description;
  String type;
  int size;
  String storagePath;
  String format;
  DateTime createAt;
  DateTime updateAt;

  MediaSchema({

    required this.chapterId,
    required this.project,
    required this.uploadedBy,
    required this.filename,
    required this.originalName,
    required this.title,
    required this.description,
    required this.type,
    required this.size,
    required this.storagePath,
    required this.format,
    required this.createAt,
    required this.updateAt,
  });
}
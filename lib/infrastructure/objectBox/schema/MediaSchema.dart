import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/ChatSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/projectSchema.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class MediaSchema{
  @Id()
  int id= 0;

  String localStatus = EntitiesStatus.PENDING as String;
  String? serverId;
  ToOne<ChapterSchema> chapterId=ToOne();
  ToOne<ProjectSchema> project =ToOne();
  String uploadedBy;
  String filename;
  String originalName;
  String title;
  String description;
  String type;
  int size;
  String storagePath;
  String format;

  @Property(type: PropertyType.date)
  DateTime createAt;

  @Property(type: PropertyType.date)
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
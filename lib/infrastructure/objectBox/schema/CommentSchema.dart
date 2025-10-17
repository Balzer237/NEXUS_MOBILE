import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:nexus_mobile1/domain/entities/comment.entity.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/ChatSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/projectSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/userSchema.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class CommentSchema {
  @Id()
  int id;
  EntitiesStatus localStatus = EntitiesStatus.PENDING;
  String? serverId;

  String type;
  String content;
  ToOne<UserSchema> author = ToOne();
  bool isVisible;
  ToOne<ChapterSchema> chapterId = ToOne();
  ToOne<ProjectSchema> projectId = ToOne();

  DateTime createAt;
  Metric metric;

  CommentSchema({
    required this.id,
    required this.type,
    required this.content,
    required this.author,
    required this.isVisible,
    required this.projectId,
    required this.createAt,
    required this.metric,
  });
}
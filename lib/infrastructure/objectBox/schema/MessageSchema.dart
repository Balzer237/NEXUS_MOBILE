import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/conversationSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/userSchema.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class MessageSchema {

  @Id()
  int id = 0;

  EntitiesStatus localStatus = EntitiesStatus.PENDING;
  String? serverId;

  ToOne<ConversationSchema> conversation = ToOne();
  String content;
  String type;
  ToOne<UserSchema>author = ToOne();
  List<dynamic> reactions;
  List<dynamic> attachments;
  String status;
  List<dynamic> readBy;
  DateTime createdAt;
  DateTime updatedAt;

  MessageSchema({
    required this.id,
    required this.conversation,
    required this.content,
    required this.type,
    required this.author,
    required this.reactions,
    required this.attachments,
    required this.status,
    required this.readBy,
    required this.createdAt,
    required this.updatedAt,
  });
}
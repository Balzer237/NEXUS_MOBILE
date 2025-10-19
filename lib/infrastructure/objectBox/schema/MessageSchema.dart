import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/conversationSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/userSchema.dart';
import 'package:objectbox/objectbox.dart';
enum MessageStatus {
  PENDING ,DELIVERED,READ
}
@Entity()
class MessageSchema {

  @Id()
  int id = 0;

  String localStatus ;
  String? serverId;
  String? replyTo;

  String? conversation;
  String content;
  String type;
  String author;
  String? receiverId;
  List<dynamic>? reactions;
  List<dynamic> attachments;
  String? status;
  List<dynamic> readBy;
  DateTime createdAt;
  DateTime updatedAt;

  MessageSchema({
     this.conversation,
    this.replyTo,
    required this.localStatus,
    required this.content,
    required this.type,
    required this.author,
     this.reactions,
    this.receiverId,
    required this.attachments,
     this.status,
    required this.readBy,
    required this.createdAt,
    required this.updatedAt,
  });
}
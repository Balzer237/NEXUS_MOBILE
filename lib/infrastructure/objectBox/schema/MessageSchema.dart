import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:nexus_mobile1/domain/entities/message.entity.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/conversationSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/topicSchema.dart';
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
  String? topicId;

  String? conversation;
  String content;
  String type;
  ToOne<UserSchema> author = ToOne();
  String? receiverId;

  ToMany<Reactions> reactions = ToMany();


  ToMany<Attachments> attachments = ToMany();
  String? status;
  ToMany<ReadBy> readBy =ToMany();

  @Property(type: PropertyType.date)
  DateTime createdAt;

  @Property(type: PropertyType.date)
  DateTime updatedAt;

  MessageSchema({
     this.conversation,
    this.replyTo,
    this.topicId,
    this.serverId,
    required this.localStatus,
    required this.content,
    required this.type,
    this.receiverId,
     this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory MessageSchema.fromEntity(MessageEntity entity){
    MessageSchema schema = MessageSchema(
      serverId: entity.id,
      conversation:entity.conversation,
      receiverId: entity.receiver,
      content: entity.content,
      type: entity.type,
      status: entity.status,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      localStatus: "${EntitiesStatus.SEND}", // si c'est une enum
    );
    schema.author.target = UserSchema.fromEntity( entity.author);
    schema.readBy.addAll(entity.readBy !=null?entity.readBy.map((r)=>ReadBy.fromEntity(r)):[]);
    schema.attachments.addAll(entity.attachments.map((a)=>Attachments.fromEntity(a)));
    return schema;
  }
}

@Entity()
class Attachments{
  @Id()
  int id=0;

  String name;

  Attachments({
    required this.name
  });

  factory Attachments.fromEntity(String e){
    return Attachments(name: e);
  }
}

@Entity()
class Reactions{
  @Id()
  int id=0;

  String name;

  Reactions({
    required this.name});

  factory Reactions.fromEntity(String e){
    return Reactions(name: e);
  }

}

@Entity()
class ReadBy{
  @Id()
  int id=0;
  String userId;

  ReadBy({
    required this.userId});

  factory ReadBy.fromEntity(String e){
    return ReadBy(userId: e);
  }


}
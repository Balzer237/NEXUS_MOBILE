
import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/conversationSchema.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class TopicSchema{

  @Id()
  int id=0;

  String serverId;
  String? localStatus = EntitiesStatus.PENDING as String;

  @Property(type: PropertyType.date)
  DateTime createdAt;

  @Property(type: PropertyType.date)
  DateTime updatedAt;

  ToOne<ConversationSchema> conversationId = ToOne();

  String title;

  TopicSchema({
    required this.conversationId,
    required this.updatedAt,
    required this.createdAt,
    required this.serverId,
    required this.title
  });

}
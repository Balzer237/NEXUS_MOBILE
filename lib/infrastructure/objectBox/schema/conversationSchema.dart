
import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class ConversationSchema{
  @Id()
  int id=0;

  EntitiesStatus localStatus = EntitiesStatus.PENDING;
  String? serverId;
  Object? settings;
  int messageCount;
  DateTime lastActivity;
  String recipientId;
  String recipientName;
  String recipientAvatar;
  int recipientReputationScore;
  String recipientLevel;

  ConversationSchema({
   this.settings,
  required this.messageCount,
  required this.lastActivity,
  required this.recipientId,
  required this.recipientName,
  required this.recipientAvatar,
  required this.recipientReputationScore,
  required this.recipientLevel,
  });
}
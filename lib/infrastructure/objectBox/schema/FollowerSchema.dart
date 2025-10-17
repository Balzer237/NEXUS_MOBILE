import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class FollowerSchema {

  @Id()
  int id = 0;

  EntitiesStatus localStatus = EntitiesStatus.PENDING;
  String? serverId;
  String username;
  String email;
  String state;
  String bio;
  String level;

  FollowerSchema({
    required this.username,
    required this.email,
    required this.state,
    required this.bio,
    required this.level,
  });
}
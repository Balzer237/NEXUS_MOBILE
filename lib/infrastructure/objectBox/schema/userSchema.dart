import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class UserSchema{

  @Id()
  int id=0;

  EntitiesStatus localStatus = EntitiesStatus.PENDING;
  String? serverId;

  String username;
  String email;
  String? avatarUrl;
  late String password;
  String state;
  late String? bio;
  late List<String>? skills;
  String level;
  int univerJointNumber;
  int followerCount;
  int followingCOunt;
  int likeTotalCount;
  int wikiPartisipation;
  int reputationScore;
  int projectsCount;
  int projectActifCount;
  int helpGivenCount;
  DateTime createdAt;
  DateTime updatedAt;
  DateTime lastLogin;

  UserSchema({
    required this.username,
    required this.email,
    required this.avatarUrl,
    required this.password,
    required this.state,
    required this.bio,
    required this.skills,
    required this.level,
    required this.univerJointNumber,
    required this.followerCount,
    required this.followingCOunt,
    required this.likeTotalCount,
    required this.wikiPartisipation,
    required this.reputationScore,
    required this.projectsCount,
    required this.projectActifCount,
    required this.helpGivenCount,
    required this.createdAt,
    required this.updatedAt,
    required this.lastLogin,
  });


}
import 'package:nexus_mobile1/auther/constants/entitiesStatus.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/MediaSchema.dart';
import 'package:objectbox/objectbox.dart';


@Entity()
class UniverSchema{

  @Id()
  int id=0;

  EntitiesStatus localStatus = EntitiesStatus.PENDING;
  String? serverId;
  String name;
  String description;
  late ToOne<MediaSchema>? logo = ToOne();
  late ToOne<MediaSchema>? baner = ToOne();
  String status;
  String visibility;
  Object state
;
  String createdBy;
  Object? rules;
  DateTime? lastActivityAt;
  DateTime createdAt;
  DateTime updateAt;

  UniverSchema({
    required this.name,
    required this.description,
     this.logo,
     this.baner,
    required this.status,
    required this.visibility,
    required this.state,
    required this.createdBy,
     this.rules,
     this.lastActivityAt,
    required this.createdAt,
    required this.updateAt,
  });

}
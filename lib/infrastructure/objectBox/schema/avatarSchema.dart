import 'package:nexus_mobile1/domain/entities/avatar.entity.dart';
import 'package:objectbox/objectbox.dart';

 @Entity()
class AvatarSchema {
  @Id()
  int id=0;

  String filename;
  String type;
  String originalName;
  int size;
  String storagePath;
  String format;

  AvatarSchema({
    required this.type,
    required this.filename,
    required this.format,
    required this.originalName,
    required this.size,
    required this.storagePath
  });

  factory AvatarSchema.fromEntity(AvatarEntity entity){
    return AvatarSchema(
        type:entity.type,
        filename: entity.filename,
        format: entity.format,
        originalName: entity.originalName,
        size: entity.size,
        storagePath: entity.storagePath
    );
  }

  Map<String,dynamic> toJson(){
    return {
      "type":type,
      "filename":filename,
      'format':format,
      "originalName":originalName,
      "size":size,
      "storagePath":storagePath,
    };
  }
}
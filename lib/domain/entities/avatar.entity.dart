class AvatarEntity {

  String filename;
  String type;
  String originalName;
  int size;
  String storagePath;
  String format;

  AvatarEntity({
    required this.type,
    required this.filename,
    required this.format,
    required this.originalName,
    required this.size,
    required this.storagePath
  });

  factory AvatarEntity.fromJson(Map<String,dynamic> json){
    return AvatarEntity(type: json["type"],
        filename: json["filename"],
        format: json["format"],
        originalName: json["originalName"],
        size: json["size"],
        storagePath: json["storagePath"]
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
class TopicEntity{

  String id;

  DateTime createdAt;

  DateTime updatedAt;

  DateTime conversationId;

  String title;

  TopicEntity({
    required this.conversationId,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
    required this.title
  });

  factory TopicEntity.fromJson(Map<String, dynamic> json){
    return TopicEntity(conversationId: json["conversationId"],
        updatedAt: json["updatedAt"],
        createdAt: json["createdAt"],
        id: json['id'],
        title: json["title"]);
  }

  Map<String,dynamic> toJson()=>{
    'updatedAt':updatedAt,
    'createdAt':createdAt,
    'id':id,
    'title':title
  };

}
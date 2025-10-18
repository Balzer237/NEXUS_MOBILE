import 'dart:io';

import 'package:nexus_mobile1/domain/entities/userEntity.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/ChatSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/CommentSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/FollowerSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/MediaSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/MessageSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/conversationSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/projectSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/univerSchema.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/userSchema.dart';
import 'package:objectbox/objectbox.dart';
import 'package:path_provider/path_provider.dart';

class ObjectBoxService{
  static late final Box<UserSchema> usersBox;
  static late final Box<ProjectSchema> projectsBox;
  static late final Box<MediaSchema> MediaBox;
  static late final Box<CommentSchema> CommentBox;
  static late final Box<FollowerSchema> FollowerBox;
  static late final Box<ChapterSchema> ChapterBox;
  static late final Box<ConversationSchema> ConversationBox;
  static late final Box<MessageSchema> MessageBox;
  static late final Box<UniverSchema> UniverBox;

   late Store store;

  static late ObjectBoxService _instance;

  static ObjectBoxService get instance {
    return _instance;
  }
  ObjectBoxService._internal(this.store){
    projectsBox = store.box<ProjectSchema>();
    usersBox = store.box<UserSchema>();
    MediaBox = store.box<MediaSchema>();
    CommentBox = store.box<CommentSchema>();
    FollowerBox = store.box<FollowerSchema>();
    ChapterBox= store.box<ChapterSchema>();
    ConversationBox= store.box<ConversationSchema>();
    MessageBox= store.box<MessageSchema>();
    UniverBox= store.box<UniverSchema>();

  }

 static Future<dynamic> create()async {
   final dir = await getApplicationDocumentsDirectory();
   final NexusObjectBoxDir = Directory('${dir.path}/nexus/database');
   if(!await NexusObjectBoxDir.exists()){
     NexusObjectBoxDir.create(recursive: true);
   }
   //final store = await openStore(directory:NexusObjectBoxDir.path);
  // _instance = ObjectBoxService._internal(store);
   
 }

}
import 'dart:io';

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

import '../../objectbox.g.dart';

class ObjectBoxService {
   late final Box<UserSchema> usersBox;
   late final Box<ProjectSchema> projectsBox;
   late final Box<MediaSchema> mediaBox;
   late final Box<CommentSchema> commentBox;
   late final Box<FollowerSchema> followerBox;
   late final Box<ChapterSchema> chapterBox;
   late final Box<ConversationSchema> conversationBox;
   late final Box<MessageSchema> messageBox;
   late final Box<UniverSchema> univerBox;

  late final Store store;

  static late ObjectBoxService _instance;
  static ObjectBoxService get instance => _instance;

  ObjectBoxService._internal(this.store) {
    projectsBox = store.box<ProjectSchema>();
    usersBox = store.box<UserSchema>();
    mediaBox = store.box<MediaSchema>();
    commentBox = store.box<CommentSchema>();
    followerBox = store.box<FollowerSchema>();
    chapterBox = store.box<ChapterSchema>();
    conversationBox = store.box<ConversationSchema>();
    messageBox = store.box<MessageSchema>();
    univerBox = store.box<UniverSchema>();
  }

  static Future<ObjectBoxService> create() async {
    print('le store!!!!!');
    final dir = await getApplicationDocumentsDirectory();
    final nexusObjectBoxDir = Directory('${dir.path}/nexus/database');
    if (!await nexusObjectBoxDir.exists()) {
      print('not istance');
      await nexusObjectBoxDir.create(recursive: true);
    }
    final store = await openStore(directory: nexusObjectBoxDir.path);
    print('opennnnnnn');
    _instance = ObjectBoxService._internal(store);
    return _instance;
  }
}

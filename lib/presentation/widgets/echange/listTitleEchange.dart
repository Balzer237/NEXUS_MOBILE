import 'package:flutter/material.dart';
import 'package:nexus_mobile1/auther/configuration/urlConfig.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/conversationSchema.dart';
import 'package:cached_network_image/cached_network_image.dart';
class Listtitleechange extends StatelessWidget {
   Listtitleechange({super.key,
     required this.conversation
   });
final ConversationSchema conversation;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CachedNetworkImage(
          imageUrl: '${UrlConfig.BaseUrlImage()}/${conversation.recipientAvatar}'
      ),

    );
  }
}

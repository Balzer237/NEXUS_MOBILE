import 'package:flutter/material.dart';
import 'package:nexus_mobile1/auther/configuration/urlConfig.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/conversationSchema.dart';
import 'package:cached_network_image/cached_network_image.dart';

class Listtitleconversation extends StatelessWidget {
  Listtitleconversation({super.key,
     required this.conversation
   });
final ConversationSchema conversation;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CachedNetworkImage(
        imageUrl: "${UrlConfig.BaseUrlImage()}/${conversation.recipientAvatar.target?.filename}",
        imageBuilder: (context,provider){
          return CircleAvatar(
            radius: 20,
            backgroundImage: provider,
          );
        },
        placeholder: (context,url){
          return CircleAvatar(
            radius: 20,
            backgroundColor: Colors.grey.shade300,
            child: CircularProgressIndicator(strokeWidth: 2,),
          );
        },
        errorWidget: (context,url,error){
          return CircleAvatar(
            radius: 20,
            backgroundColor: Colors.grey.shade300,
          );
        },
      ),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(conversation.recipientName,style: Theme.of(context).textTheme.bodyLarge,),
          Text(conversation.lastActivity.toLocal().toString(),style: TextStyle(color: Colors.grey.shade400)),
        ],
      ),
      subtitle: Text(conversation.lastMessage.target!.content,style: TextStyle(color: Colors.grey.shade400),),
      trailing: Icon(Icons.more_vert),
    );
  }
}

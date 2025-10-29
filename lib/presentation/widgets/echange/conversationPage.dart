
import 'package:flutter/material.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/conversationSchema.dart';
import 'package:nexus_mobile1/infrastructure/repositoryImplementation/dio/chatService.dart';
import 'package:nexus_mobile1/objectbox.g.dart';
import 'package:nexus_mobile1/presentation/controllers/coversationController.dart';
import 'package:nexus_mobile1/presentation/widgets/echange/listTitleConversation.dart';

class Conversationpage extends StatefulWidget {
   Conversationpage({super.key,required this.conversationController});
   final ConversationController conversationController;
  @override
  State<Conversationpage> createState() => _ConversationpageState();
}

class _ConversationpageState extends State<Conversationpage> {



  @override
  void initState() {
    super.initState();
   }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: widget.conversationController.watchConversations(),
        builder: (context,snapshot){
          if(snapshot.connectionState == ConnectionState.waiting){
            return Center(child: CircularProgressIndicator(),);
          }
          if(snapshot.hasError){
            return Center(child: Text('Something went wrong!'),);
          }
          var conver = snapshot.data??[];
          if(conver.length==0){
            return Center(child: Text('Empty!'),);
          }
          return ListView.builder(
            itemCount: conver.length,
              itemBuilder: (context,index){
                return Listtitleconversation(conversation: conver[index]);
              }
          );
        }
    );
  }
}

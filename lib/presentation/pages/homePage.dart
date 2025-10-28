import 'package:flutter/material.dart';
import 'package:nexus_mobile1/auther/utils/onlyneVerification.dart';
import 'package:nexus_mobile1/infrastructure/repositoryImplementation/dio/chatService.dart';
import 'package:nexus_mobile1/infrastructure/sharePreference/appSharedPref.dart';
import 'package:nexus_mobile1/presentation/controllers/coversationController.dart';
import 'package:nexus_mobile1/presentation/pages/echange.dart';
import 'package:nexus_mobile1/presentation/pages/setting.dart';
import 'package:nexus_mobile1/presentation/pages/univers.dart';
import 'package:nexus_mobile1/presentation/widgets/global/bottomNavigationBar.dart';
import 'package:get/get.dart';
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  final ChatService chatService = ChatService();
  late final ConversationController conversationController;
  late DateTime lastSyncDate ;

  getLastSyncDate()async{
    conversationController.syncConversations(startDate: await AppSharedPreference.getLastMessageDate());
  }
  @override
  void initState() {
    super.initState();
    conversationController = Get.put(ConversationController(chatService));
    WidgetsBinding.instance.addPostFrameCallback((_)=>getLastSyncDate());
  }

  int currentIndex= 0;
final AllPages=[
  Univers(),
  Echange(),
  Setting(),
];
onNavigation(int index){
   setState(() {
     currentIndex=index;
   });
}

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: AllPages[currentIndex],
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 2,vertical: 2),
        color: Colors.white.withOpacity(0.7),

        child: Bottomnavigationbar(
          onNavigate: onNavigation,
        ),
      )
    );
  }
}

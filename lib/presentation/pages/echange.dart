import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:nexus_mobile1/infrastructure/repositoryImplementation/dio/chatService.dart';
import 'package:nexus_mobile1/presentation/controllers/coversationController.dart';
import 'package:nexus_mobile1/presentation/widgets/echange/autherPage.dart';
import 'package:nexus_mobile1/presentation/widgets/echange/conversationPage.dart';
import 'package:nexus_mobile1/presentation/widgets/global/connectivityStatus.dart';
import 'package:objectbox/objectbox.dart';
import 'package:get/get.dart';

class Echange extends StatefulWidget {
   Echange({super.key});

  @override
  State<Echange> createState() => _EchangeState();
}

class _EchangeState extends State<Echange> with SingleTickerProviderStateMixin{
  late TabController tabController ;
  final _keySeach = GlobalKey<FormBuilderState>();
  late ScrollController _scrollController =ScrollController() ;
  final ChatService chatService = ChatService();
  late final ConversationController conversationController;
  
  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 1, vsync: this);
    conversationController = Get.put(ConversationController(chatService));
  }
  
  @override
  Widget build(BuildContext context) {

    return SafeArea(
        child: Scaffold(
          extendBodyBehindAppBar: true,
          body: NestedScrollView(
              headerSliverBuilder: (context,bodyIsScrolled){
                return[
                  SliverAppBar(
                    leading: TextButton(onPressed: (){}, child: Text("Modifier")),
                    centerTitle: true,
                    title: Connectivitystatus(),
                    actions: [
                      Row(
                        children: [
                          IconButton(onPressed: (){}, icon: Icon(Icons.add_circle_outline_outlined ,size: 20,))
                        ],
                      )
                    ],
                    expandedHeight: 50,
                    flexibleSpace: FlexibleSpaceBar(),
                  ),
                  SliverPersistentHeader(
                    pinned: false,
                    delegate: _searchPersistenceHeaderDelegate(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: FormBuilder(
                          key: _keySeach,
                          child: FormBuilderTextField(
                            name: 'search',
                            decoration: const InputDecoration(
                              prefixIcon: Icon(Icons.search),
                              hintText: 'Search Conversation',
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: _TabBarDelegate(
                      TabBar(
                        tabAlignment:TabAlignment.start,
                        isScrollable:true,
                        dividerColor: Colors.grey.shade400,
                        controller: tabController,
                        tabs: const [
                          Tab(text: "Tous"),
                        ],
                      ),
                    ),
                  ),
                ];
              },
              body: TabBarView(
                controller: tabController,
                children: [
                  Conversationpage(conversationController: conversationController,),
                ],
              ),
          ),
        )
    );

  }
}

class _searchPersistenceHeaderDelegate extends SliverPersistentHeaderDelegate{
  final Widget child;
  _searchPersistenceHeaderDelegate({required this.child});

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {

   return  Container(color: Colors.white, child: child);
  }

  @override
  double get maxExtent => 60;
  @override
  double get minExtent => 60;
  @override
  bool shouldRebuild(oldDelegate) => false;
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  _TabBarDelegate(this.tabBar);

  @override
  Widget build(context, shrinkOffset, overlapsContent) => Container(color: Colors.white, child: tabBar);
  @override
  double get maxExtent => tabBar.preferredSize.height;
  @override
  double get minExtent => tabBar.preferredSize.height;
  @override
  bool shouldRebuild(oldDelegate) => false;
}

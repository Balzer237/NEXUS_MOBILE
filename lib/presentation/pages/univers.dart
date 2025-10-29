import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/univerSchema.dart';
import 'package:nexus_mobile1/presentation/pages/univer/allUniver.dart';
import 'package:nexus_mobile1/presentation/pages/univer/myUniver.dart';
import 'package:nexus_mobile1/presentation/widgets/global/connectivityStatus.dart';

class Univers extends StatefulWidget {
  const Univers({super.key});

  @override
  State<Univers> createState() => _UniversState();
}

class _UniversState extends State<Univers> with SingleTickerProviderStateMixin {
  late ScrollController _scrollController =ScrollController() ;
  late TabController tabController;
  final _keySeach = GlobalKey<FormBuilderState>();

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_){
      _scrollController.jumpTo(60);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        controller: _scrollController,
        headerSliverBuilder: (context, boxIsScrolled) {
          return [
            SliverAppBar(
              pinned:true,
              title: Connectivitystatus(),
              backgroundColor: Colors.white,
              expandedHeight: 50,
              flexibleSpace: FlexibleSpaceBar(),
            ),
            
            SliverPersistentHeader(
              pinned: false,
              delegate: _SearchBarDelegate(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: FormBuilder(
                    key: _keySeach,
                    child: FormBuilderTextField(
                      name: 'search',
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        hintText: 'Search univer',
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
                  dividerColor: Colors.grey.shade400,
                  controller: tabController,
                  tabs: const [
                    Tab(text: "Nexus Univers Community"),
                    Tab(text: "My Univers"),
                  ],
                ),
              ),
            ),
          ];
        },

        body: TabBarView(
          controller: tabController,
          children: [
            Alluniver(),
            Myuniver(),
          ],
        ),
      ),
    );
  }
}


/// Sticky TabBar Delegate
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

// SearchBar Delegate
class _SearchBarDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;
  _SearchBarDelegate({required this.child});

  @override
  Widget build(context, shrinkOffset, overlapsContent) => Container(color: Colors.white, child: child);
  @override
  double get maxExtent => 60;
  @override
  double get minExtent => 60;
  @override
  bool shouldRebuild(oldDelegate) => false;
}


//
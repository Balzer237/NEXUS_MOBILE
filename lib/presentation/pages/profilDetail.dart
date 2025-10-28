import 'package:flutter/material.dart';
import 'package:nexus_mobile1/auther/configuration/urlConfig.dart';
import 'package:nexus_mobile1/auther/utils/onlyneVerification.dart';
import 'package:nexus_mobile1/domain/entities/userEntity.dart';
import 'package:nexus_mobile1/infrastructure/sharePreference/appSharedPref.dart';
import 'package:nexus_mobile1/presentation/controllers/userController.dart';
import 'package:nexus_mobile1/presentation/widgets/profil/allProjectUser.dart';
import 'package:nexus_mobile1/presentation/widgets/profil/userFollower.dart';
import 'package:nexus_mobile1/presentation/widgets/profil/userFollowings.dart';
import 'package:nexus_mobile1/presentation/widgets/userLevelBage.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:get/get.dart';
class Profildetail extends StatefulWidget {
  const Profildetail({super.key});

  @override
  State<Profildetail> createState() => _ProfildetailState();
}

class _ProfildetailState extends State<Profildetail> with SingleTickerProviderStateMixin {
  late TabController tabController;
  UserEntity? user;
  final UserController userController = Get.put(UserController());

  getUser() async {
    final UserEntity u = await AppSharedPreference.getUserInfo();
    setState(() => user = u);
    userController.getMe(userId: u.id);
    if(CheckConnectivity.isConnected){
      print('connectivity ${CheckConnectivity.isConnected}');
      final UserEntity second = await AppSharedPreference.getUserInfo();
      setState(() => user = second);
    }
  }

  @override
  void initState() {
    super.initState();
    getUser();

    tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    if (user == null) {
      return Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: NestedScrollView(
          headerSliverBuilder: (context, boxIsScrolled) {
            return [
              SliverAppBar(
                pinned: true,
                expandedHeight: 230,
                backgroundColor: Colors.white,
                elevation: 0,
                centerTitle: true,
                title: boxIsScrolled
                    ? Text(user!.username, style: Theme.of(context).textTheme.titleMedium)
                    : Text(user!.username,style: TextStyle(color: Colors.black),),
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: Align(
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CachedNetworkImage(
                              imageUrl: "${UrlConfig.BaseUrlImage()}/${user!.avatarUrl?.filename}",
                              imageBuilder: (context,provider){
                                return CircleAvatar(
                                  radius: 40,
                                  backgroundImage: provider,
                                );
                              },
                              placeholder: (context,url){
                                return CircleAvatar(
                                  radius: 40,
                                  backgroundColor: Colors.grey.shade300,
                                  child: CircularProgressIndicator(strokeWidth: 2,),
                                );
                              },
                              errorWidget: (context,url,error){
                                return CircleAvatar(
                                  radius: 40,
                                  backgroundColor: Colors.grey.shade300,
                                );
                              },
                              ),
                              SizedBox(height: 12),

                              Text(user!.email, style: TextStyle(color: Colors.grey)),
                              SizedBox(height: 4),
                              Text("Membre depuis ${user!.createdAt.toLocal().toString().split(' ').first}",
                                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                            ],
                          ),
                        )
                      ),
                      Positioned(
                        right: 4,
                          bottom: 0,
                          child: Padding(
                            padding: EdgeInsets.only(bottom: 16,right: 16),
                            child:  Userlevelbage(level: user!.level),
                          )
                      )
                    ],
                  )
                ),
              ),

              // ---- Stats Box ----
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.white,
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _statItem("Followers", user!.followerCount),
                            _statItem("Followings", user!.followingCOunt),
                            _statItem("Univers", user!.univerJointNumber),
                          ],
                        ),
                        SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _statItem("Likes", user!.likeTotalCount),
                            _statItem("Wiki", user!.wikiPartisipation),
                            _statItem("Projets", user!.projectsCount),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // ---- TabBar au milieu ----
              SliverPersistentHeader(
                pinned: true,
                delegate: _TabBarDelegate(
                  TabBar(
                    controller: tabController,
                    labelColor: Colors.black,
                    dividerColor: Colors.grey.shade300,
                    tabs: const [
                      Tab(text: "Projects"),
                      Tab(text: "Followers"),
                      Tab(text: "Followings"),
                    ],
                  ),
                ),
              ),
            ];
          },

          body: TabBarView(
            controller: tabController,
            children: const [
              Allprojectuser(),
              Userfollower(),
              Userfollowings(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statItem(String label, int value) {
    return Column(
      children: [
        Text("$value", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        SizedBox(height: 4),
        Text(label, style: TextStyle(color: Colors.grey.shade600)),
      ],
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  _TabBarDelegate(this.tabBar);

  @override
  Widget build(context, shrinkOffset, overlapsContent) =>
      Container(color: Colors.white, child: tabBar);

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  bool shouldRebuild(oldDelegate) => false;
}

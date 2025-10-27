import 'package:flutter/material.dart';
import 'package:nexus_mobile1/domain/entities/userEntity.dart';
import 'package:nexus_mobile1/infrastructure/sharePreference/appSharedPref.dart';
import 'package:nexus_mobile1/presentation/widgets/profil/allProjectUser.dart';
import 'package:nexus_mobile1/presentation/widgets/profil/userFollower.dart';
import 'package:nexus_mobile1/presentation/widgets/profil/userFollowings.dart';

class Profildetail extends StatefulWidget {
  const Profildetail({super.key});

  @override
  State<Profildetail> createState() => _ProfildetailState();
}

class _ProfildetailState extends State<Profildetail>  with SingleTickerProviderStateMixin {
  late TabController tabController;
  UserEntity? user;
  getUser()async{
    final UserEntity userData =await AppSharedPreference.getUserInfo();
    print('user data ${userData.email} ${userData.avatarUrl} ${userData.toJson()}');
    setState(() {
      user= userData;
    });
  }

  @override
  void initState() {
    super.initState();
    getUser();
    tabController = TabController(length: 3, vsync: this);

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child:  Padding(
            padding: EdgeInsets.all(16),
            child: NestedScrollView(
                headerSliverBuilder: (context,boxIsScrolled) {
                  return [
                    SliverAppBar(
                      pinned: true,
                      title: boxIsScrolled?Row(children: [Text(user!.username), Container(child: Text("${user!.reputationScore}"),)],):null,
                      expandedHeight: 200,
                      flexibleSpace: FlexibleSpaceBar(
                        background: Container(
                          width: double.infinity,
                          color: Colors.transparent,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              ClipRRect(
                                child: Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(100),
                                      color: Colors.red
                                  ),
                                ),
                              ),
                              SizedBox(height: 12,),
                              Text(user!.username,style: Theme.of(context).textTheme.bodyLarge,),
                              SizedBox(height: 12,),
                              Text(user!.email,style: Theme.of(context).textTheme.bodyLarge,),

                              Text("Creer le ${user!.createdAt.toLocal()}",style: Theme.of(context).textTheme.bodyLarge,),

                            ],
                          ),
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: SizedBox(height: 16,),
                    ),
                    SliverToBoxAdapter(
                      child:  Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16)
                        ),
                        child: Column(
                          children: [
                            Align(child: Text('Statistiques'),alignment: Alignment.topLeft,),
                            SizedBox(height: 12,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('${user!.followerCount} Follower(s)'),
                                Text('${user!.followingCOunt} Following(s)'),
                                Text('${user!.univerJointNumber} Univer(s) rejoin'),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('${user!.likeTotalCount} Like(s)'),
                                Text('${user!.wikiPartisipation} Contribution(s) au wiki'),
                                Text('${user!.projectsCount} Project(s) total realise'),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('${user!.projectActifCount} Project(s) enCours'),
                                Text('${user!.helpGivenCount} Aide(s) apporte'),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                    SliverPersistentHeader(
                        pinned: true,
                        delegate: _TabBarDelegate(
                          TabBar(
                            dividerColor: Colors.transparent,
                            controller: tabController,
                            tabs: const [
                              Tab(text: "Projects"),
                              Tab(text: "Followers"),
                              Tab(text: "Followings"),
                            ],
                          ),
                        )
                    )

                  ];
                },
                body: TabBarView(
                    controller: tabController,
                    children: [
                      Allprojectuser(),
                      Userfollower(),
                      Userfollowings(),
                    ]
                )
            ),
          )
      )


    );
  }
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

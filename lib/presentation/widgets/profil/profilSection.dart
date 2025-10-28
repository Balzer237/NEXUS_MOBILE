import 'package:flutter/material.dart';
import 'package:nexus_mobile1/domain/entities/userEntity.dart';
import 'package:nexus_mobile1/infrastructure/sharePreference/appSharedPref.dart';
import 'package:nexus_mobile1/presentation/pages/profilDetail.dart';
import 'package:nexus_mobile1/presentation/widgets/global/customDialog.dart';
import 'package:nexus_mobile1/presentation/widgets/global/settingCustomButton.dart';
import 'package:nexus_mobile1/presentation/widgets/profil/profilCard.dart';
import 'package:get/get.dart';
enum Section{
  MY_ACCOUNT,
  AUTHER,
  HELP,
  ACTIVITY,
  ACCESS
}
class ProfileAction {
  final String label;
  final IconData icon;
  final VoidCallback onClick;
  final Section section;


  ProfileAction({
    required this.section,
    required this.label,
    required this.icon,
    required this.onClick,
  });
}

class Profilsection extends StatefulWidget {
  const Profilsection({super.key});

  @override
  State<Profilsection> createState() => _ProfilsectionState();
}

class _ProfilsectionState extends State<Profilsection> {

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

  }
  goToProfil(){
    print('debut');
    Get.to(()=>Profildetail());
  }
  @override
  Widget build(BuildContext context) {
    final List<ProfileAction> actions = [
     ProfileAction(label: "Mon profil", icon: Icons.person, onClick: goToProfil,section: Section.MY_ACCOUNT),
      ProfileAction(label: "Collaboration en cours", icon: Icons.people_outline, onClick: (){},section: Section.ACTIVITY),
      ProfileAction(label: "Confidentialité et sécurité", icon: Icons.lock_outline, onClick: (){},section: Section.MY_ACCOUNT),
      ProfileAction(label: "Langue", icon: Icons.language_outlined, onClick: (){},section: Section.ACCESS),
      ProfileAction(label: "Apparence", icon: Icons.color_lens_outlined, onClick: (){},section: Section.ACCESS),
      ProfileAction(label: "A propos", icon: Icons.info, onClick: (){},section: Section.AUTHER),
     // ProfileAction(label: "Se deconnecter", icon: Icons.backspace_sharp, onClick: CustomDialog.show(title: 'Se deconnecter', description: 'Confirmer la deconnection'),section: Section.AUTHER),
    ];
    return
      user!=null?
     Padding(padding: EdgeInsets.all(16),
     child:  CustomScrollView(
       slivers: [
         SliverAppBar(
           backgroundColor: Colors.transparent,
           title: Text(user!.username),
           centerTitle: true,
           pinned: true,
           expandedHeight: 250.0,
           flexibleSpace: Profilcard(user: user!),

         ),

         SliverList(
             delegate: SliverChildBuilderDelegate(
                   (context, index) {
                 final action = actions[index];
                 return Column(
                   children: [
                     Settingcustombutton(
                       label: action.label,
                       icon: action.icon,
                       onClick: action.onClick,
                     ),
                     SizedBox(height: 8)
                   ],
                 );
               },
               childCount: actions.length,
             )
         )

       ],
     ),)
          :Center(child: CircularProgressIndicator(),);
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexus_mobile1/presentation/controllers/userController.dart';
import 'package:nexus_mobile1/presentation/widgets/user/customUserDetail.dart';

class Userfollowings extends StatefulWidget {
  const Userfollowings({super.key});

  @override
  State<Userfollowings> createState() => _UserfollowingsState();
}

class _UserfollowingsState extends State<Userfollowings> {
  UserController userController = Get.put(UserController());

  void initState() {
    super.initState();
    userController.getUserFollowings(limit: 50, page: 1);
  }

  @override
  Widget build(BuildContext context) {
    return Obx((){
      if(userController.followerIsLoading.value){
        return Center(child: CircularProgressIndicator(strokeWidth: 2,),);
      }else if(userController.followerIsLoading.value==false&&userController.followers.length==0){
        return Center(child: Text('Aucun suivie. Commencez par suivre des personnes pour les affiche ici',),);

      }else if(userController.followerIsLoading.value&&userController.followers.length>0){
        return ListView.builder(
            itemCount: userController.followers.length,
            itemBuilder: (context,index)=>Customuserdetail(user: userController.followers[index], onClick: (){})
        );
      }else{
        return Center(child: Text('Something went wrong'),);
      }
    });
  }
}

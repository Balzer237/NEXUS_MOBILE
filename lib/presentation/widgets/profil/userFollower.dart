import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexus_mobile1/presentation/controllers/userController.dart';
import 'package:nexus_mobile1/presentation/widgets/user/customUserDetail.dart';

class Userfollower extends StatefulWidget {
   const Userfollower({super.key});

  @override
  State<Userfollower> createState() => _UserfollowerState();
}

class _UserfollowerState extends State<Userfollower> {
  UserController userController = Get.put(UserController());
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    userController.getUserFollowers(limit: 50, page: 1);
  }
  @override
  Widget build(BuildContext context) {
    return Obx((){
     if(userController.followerIsLoading.value){
       return Center(child: CircularProgressIndicator(strokeWidth: 2,),);
     }else if(userController.followerIsLoading.value==false&&userController.followers.length==0){
       return Center(child: Text('Aucun follower. ',),);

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

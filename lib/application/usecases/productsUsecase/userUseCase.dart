import 'package:get/get.dart';
import 'package:nexus_mobile1/domain/repositoriesInterface/userRepositoryInterface.dart';
import 'package:nexus_mobile1/infrastructure/sharePreference/appSharedPref.dart';
import 'package:nexus_mobile1/presentation/widgets/loginForm.dart';

class UserUsecase{
  late final UserRepositoryInterface repository ;
    UserUsecase({
      required this.repository
  });

   createAccount({required String email, required String password,required String username, bio})async{
     try{
       final user = await repository.createAccount(email: email, password: password, username: username,bio:bio);
       return user;
     }catch(e){

     }
  }

  getUserById({required String userId})async{
    try{

      final user = await repository.getUserById(id: userId);
      return user;
    }catch(e){
      return e;
    }
  }
  getMe({required String userId})async{
    try{

      final user = await repository.getUserById(id: userId);
      return user;
    }catch(e){
      return e;
    }
  }
  login({required String email, required String password})async{
    try{
      final response = await repository.loggin(email: email, password: password);
      return response;
    }catch(e){
      return e;
    }
  }
  logout()async{
      AppSharedPreference.removerToken();
      AppSharedPreference.saveAllReadyAuth(value: false);
       await repository.loggOut();
       Get.to(()=>Loginform());
  }
  getAllUser({int limit=50,required int page})async{
    try{

      final userReponse= await repository.getAllUser(limit: limit, page: page);
      return userReponse;
    }catch(e){

    }
  }

  getUserFollowers({required int limit,required int page})async{
    try{
      final follower= await repository.getFollower(limit: limit,page: page);
     return follower;
    }catch(e){

    }
  }
  getUserFollowings({required int limit,required int page})async{
    try{
      final following= await repository.getFollowing(limit: limit,page: page);
      return following;
    }catch(e){

    }
  }
  followUser({required String id})async{
    try{
      await repository.followUser(userToFollowId: id);
    }catch(e){

    }
  }
  unFollowUser({required String id})async{
    try{
      await repository.unFollowUser(userToUnfollowId: id);
    }catch(e){

    }
  }

  updateBio({required String newBio})async{
    try{
     final response=  await repository.updateBio(newBio: newBio);
     return response;
    }catch(e){

    }
  }
  updateAvatar({required file})async{
    try{

      final response =await repository.updateAvatar(file: file);
      return response;
    }catch(e){

    }finally{

    }
  }
}
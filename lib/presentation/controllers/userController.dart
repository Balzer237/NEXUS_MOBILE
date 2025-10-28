
import 'package:get/get.dart';
import 'package:nexus_mobile1/application/usecases/productsUsecase/userUseCase.dart';
import 'package:nexus_mobile1/domain/entities/userEntity.dart';
import 'package:nexus_mobile1/infrastructure/repositoryImplementation/dio/dioUserRepositoryImplementation.dart';
import 'package:nexus_mobile1/infrastructure/sharePreference/appSharedPref.dart';
import 'package:nexus_mobile1/presentation/pages/homePage.dart';
import 'package:nexus_mobile1/presentation/widgets/loginForm.dart';

class UserController extends GetxController{
  UserUsecase usecase = UserUsecase(repository: DioRepositoryImplementation());
  RxBool loginIsLoading = false.obs;
  RxBool userByIdIsLoading = false.obs;
  RxBool allUserIsLoading = false.obs;
  RxBool followerIsLoading = false.obs;
  RxBool followingIsLoading = false.obs;
  RxBool updateAvatarIsLoading = false.obs;
  RxBool createAccountIsLoading = false.obs;
  RxList<UserEntity> users = <UserEntity>[].obs;
  RxList<UserEntity> followers = <UserEntity>[].obs;
  RxList<UserEntity> followings = <UserEntity>[].obs;
  final DioRepositoryImplementation repository = DioRepositoryImplementation();

   getUserById({required String userId})async{
    try{
      userByIdIsLoading.value = true;
      final user = await usecase.getUserById(userId: userId);
      return user;
    }catch(e){
      return e;
    }finally{
      userByIdIsLoading.value = false;
    }
  }
    getMe({required String userId})async{
    try{
      userByIdIsLoading.value = true;
      final user = await usecase.getUserById(userId: userId);
      AppSharedPreference.saveUserInfo(user);
      return user;
    }catch(e){
      return e;
    }finally{
      userByIdIsLoading.value = false;
    }
  }


   login({required String email, required String password})async{
    try{
      loginIsLoading.value = true;
      final response = await usecase.login(email: email, password: password);
      AppSharedPreference.saveToken(token: response["access_token"]);
      final  user = await usecase.getUserById(userId: response['id']);
      if(user!=null){
        AppSharedPreference.saveUserInfo(user);
        AppSharedPreference.saveAllReadyAuth(value: true);
        Get.off(()=>MyHomePage());
      }
    }catch(e){
      return e;
    }finally{
      loginIsLoading.value = false;
    }
  }
    logout()async{
       await usecase.logout();
    }

  createAccount({required String email, required String password,required String username, bio})async{
    createAccountIsLoading.value=true;
    try{
      await usecase.createAccount(email: email, password: password, username: username,bio:bio);
      Get.to(()=>Loginform());
    }catch(e){

    }finally{
      createAccountIsLoading.value = false;
    }
  }
  getAllUser({int limit=50,required int page})async{
    try{
      allUserIsLoading.value = true;
      final userReponse= await usecase.getAllUser(limit: limit, page: page);
      users.addAll(userReponse);
    }catch(e){

    }
  }

  getUserFollowers({required int limit,required int page})async{
     try{
       followerIsLoading.value = true;
       final follower= await usecase.getUserFollowers(limit: limit,page: page);
       followers.addAll(follower);

     }catch(e){

     }finally{followerIsLoading.value = false;}
  }
  getUserFollowings({required int limit,required int page})async{
    try{
      followingIsLoading.value = true;
      final following= await usecase.getUserFollowings(limit: limit,page: page);
      followings.addAll(following);
    }catch(e){

    }finally{
      followingIsLoading.value = false;
    }
  }
  followUser({required String id})async{
     try{
       await usecase.followUser(id: id);
     }catch(e){

     }
  }
  unFollowUser({required String id})async{
    try{
      await usecase.unFollowUser(id: id);
    }catch(e){

    }
  }

  updateBio({required String newBio})async{
     try{
       await usecase.updateBio(newBio: newBio);
     }catch(e){

     }
  }
  updateAvatar({required file})async{
     try{
       updateAvatarIsLoading.value = true;
       await repository.updateAvatar(file: file);
     }catch(e){

     }finally{
       updateAvatarIsLoading.value = false;
     }
  }


}
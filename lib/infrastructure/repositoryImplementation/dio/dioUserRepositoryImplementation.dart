import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:nexus_mobile1/domain/entities/follower.entity.dart';
import 'package:nexus_mobile1/domain/entities/userEntity.dart';
import 'package:nexus_mobile1/domain/repositoriesInterface/userRepositoryInterface.dart';
import 'package:nexus_mobile1/infrastructure/dto.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/userSchema.dart';
import 'package:nexus_mobile1/infrastructure/sharePreference/appSharedPref.dart';
import 'package:nexus_mobile1/presentation/pages/homePage.dart';
import '../../../auther/configuration/dioConfiguration.dart';

class DioRepositoryImplementation implements UserRepositoryInterface{
  final instanceDio = DioConfig.instance;

  @override
  loggin({required String email, required String password})async{
    final dio = instanceDio.getDio();
    try{
      final result = await dio.post('/auth-module', data:{'email':email,'password':password});
      if(result.statusCode==201||result.statusCode==200){
        return result.data;
      }
    }catch(e){
      print('error $e');
      return e;
    }

  }
  @override
  createAccount({required String email, required String password,required String username, bio})async{
    final dio = instanceDio.getDio();
    try{
      final bodyRequest ={
        "email":email,
        "password":password,
        username:"username",
        if(bio!=null)'bio':bio,
      };
      print('le body de create user $bodyRequest');
      final result = await dio.post('/users', data:bodyRequest);
      print('le resulta de l\'user creer $result');
      if(result.statusCode==201||result.statusCode==200){
        return result.data;
      }
    }catch(e){
      print('error create user $e');
      return e;
    }

  }
  getUserById({required String id})async{
    final dio = instanceDio.getDio();
    try{
      final user = await dio.get('/users/$id');
      print('le user ${user}');
      if(user.statusCode==201||user.statusCode==200){
        final UserEntity logUser = UserEntity.fromJson(user.data['data']);
        return logUser;
      }
    }catch(e){
      print('error $e');
      return e;
    }
  }
  getFollower({required int limit, required int page})async{
    final dio = instanceDio.getDio();
    try{
      final query ={
        "limit":limit,
        "page":page,
      };
      final follower = await dio.get('/users/followers' ,queryParameters:query);
      List<UserEntity> user=[];
      for(Map<String,dynamic>json in follower.data){
        user.add(UserEntity.fromJson(json));
      }
      return user;
    }catch(e){
      return e;
    }
  }


  getFollowing({required int limit, required int page})async{
    final dio = instanceDio.getDio();
    try{
      final query ={
        "limit":limit,
        "page":page,
      };
      final following = await dio.get('/users/followings' ,queryParameters:query);
      List<UserEntity> user=[];
      for(Map<String,dynamic>json in following.data){
         user.add(UserEntity.fromJson(json));
      }
      print('les followings $user');
      return user;
    }catch(e){
      return e;
    }
  }
  getAllUser({required int limit, required int page})async{
    final dio = instanceDio.getDio();
    try{
      final query ={
        "limit":limit,
        "page":page,
      };
      final users = await dio.get('users' ,queryParameters:query);
      List<UserEntity> user=[];
      for(Map<String,dynamic>json in users.data){
        user.add(UserEntity.fromJson(json));
      }
      print('les users $user');
      return user;
    }catch(e){
      return e;
    }
  }


  loggOut()async{
    final dio = instanceDio.getDio();
    try{
      print('dans la deconnexion');

      return {'message':true};
    }catch(e){
      print('error');
      return {'message':false};
    }

  }

  @override
  updateAvatar({required file}) async{
    final dio = await instanceDio.getDio();
    try{
      final formdata = FormData.fromMap({
        'file': await MultipartFile.fromFileSync(file)
      });
      final response = await dio.path('/users/update-avatar',body:formdata,
      options:Options(headers: {'Content-Type':'multipart/form-data'}),);
      final userEntity = UserEntity.fromJson(response.data);
      AppSharedPreference.saveUserInfo(userEntity);
      return userEntity;
    }on DioException {
      print('error 123');
    }
  }

  @override
  Future<UserEntity> updatePassword({required String idUser,required String allPassword, required String newPassword}) async{
    final data = {
      'allPassword':allPassword,
      'newPassword':newPassword,
    };
    final dio = await instanceDio.getDio();
    try{
      final response = await dio.put('/users/update-password/${idUser}',body:data);
      return UserEntity.fromJson(response.data);
    }on DioException {
      throw Exception('error');

    }
  }

  @override
  followUser({ required String userToFollowId}) async{
    final dio = instanceDio.getDio();
    try{
      final response = await dio.post('/users/follow/$userToFollowId');
      UserEntity user = UserEntity.fromJson(response.data);
      return response.data;
    }catch(e){
      return e;
    }
  }

  @override
  unFollowUser({required String userToUnfollowId }) async{
    final dio = await instanceDio.getDio();
    try{
      final response = await dio.post(
          '/users/unfollow/${userToUnfollowId}');
      return response.data;
    }catch(e) {
      print('error 123');
      return e;
    }
  }

  @override
  updateBio({required String newBio}) {
    // TODO: implement updateBio
    throw UnimplementedError();
  }

  @override
  Future<UserEntity> updateSkill({required String userId, required String skills})async {
    final dio = await instanceDio.getDio();
    try{
      final response = await dio.path(
          '/users/add-skills/${userId}',
          body:{'description':skills});
      return UserEntity.fromJson(response.data);
    }on DioException {
      throw Exception('');
      print('error 123');
    }
  }

  @override
  suspendUser({required String userId, required String reason, required int duration}) async{
    final body ={
      reason:reason,
      duration:duration
    };
    final dio = await instanceDio.getDio();
    try{
      final response = await dio.path(
          '/users/suspend/${userId}',
          body:body
      );
      return response.data;
    }on DioException {
      print('error 123');
    }
  }
}
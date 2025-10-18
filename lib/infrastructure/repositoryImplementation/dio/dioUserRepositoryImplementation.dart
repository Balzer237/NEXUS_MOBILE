import 'package:dio/dio.dart';
import 'package:nexus_mobile1/domain/entities/follower.entity.dart';
import 'package:nexus_mobile1/domain/entities/userEntity.dart';
import 'package:nexus_mobile1/domain/repositoriesInterface/userRepositoryInterface.dart';
import 'package:nexus_mobile1/infrastructure/dto.dart';

import '../../../auther/configuration/dioConfiguration.dart';

class DioRepositoryImplementation implements UserRepositoryInterface{
  final instanceDio = DioConfig.instance;
  @override
  Future<UserEntity> createAccount(CreateUser data) async {
    final dio = await instanceDio.getDio();
    try{
      print('la data ${data}');
      final response = await dio.post('users/create',body:data);
      return UserEntity.fromJson(response.data);
    }on DioException {
      print('error 123');
      throw Exception('error create user');
    }
  }

  @override
  login({required String email, required String password})async {
    final data = {
      'email':email,
      'password':password
    };
    final dio = await instanceDio.getDio();
    try{
      final response = await dio.post('/auth-module',body:data);
      print('log responce ${response}');
      return response.data;
    }on DioException {
      print('error 123');
    }
  }

  @override
  updateAvatar({required file, required String userId}) async{
    final dio = await instanceDio.getDio();
    try{
      final formdata = FormData.fromMap({
        'file': await MultipartFile.fromFileSync(file)
      });
      final response = await dio.path('/users/update-avatar',body:formdata,
      options:Options(headers: {'Content-Type':'multipart/form-date'}),);
      return response.data;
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
    final dio = await instanceDio.getDio();
    try{
      final response = await dio.path('/users/follow/${userToFollowId}');
      return response.data;
    }on DioException {
      print('error 123');
    }
  }
  @override
  unFollowUser({required String userToUnfollowId }) async{
    final dio = await instanceDio.getDio();
    try{
      final response = await dio.post(
          '/users/unfollow/${userToUnfollowId}');
      return response.data;
    }on DioException {
      print('error 123');
    }
  }

  @override
  Future<List<FollowerEntity>> getFollower({required String userId}) async{
    final dio = await instanceDio.getDio();
    try{
      final response = await dio.post(
          '/users/followers/${userId}');
      return response.data.map((f)=>FollowerEntity.formJson(f));
    }on DioException {
      throw Exception('');
      print('error 123');
    }
  }

  @override
  Future<List<FollowerEntity>> getFollowing({required String userId})async {
    final dio = await instanceDio.getDio();
    try{
      final response = await dio.post(
          '/users/following/${userId}');
      return response.data.map((f)=>FollowerEntity.formJson(f));
    }on DioException {
      throw Exception('');
      print('error 123');
    }
  }


  @override
  updateBio(data) {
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
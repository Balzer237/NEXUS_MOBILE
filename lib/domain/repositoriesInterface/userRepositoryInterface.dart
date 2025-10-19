import 'package:nexus_mobile1/domain/entities/userEntity.dart';
import 'package:nexus_mobile1/infrastructure/dto.dart';

interface class UserRepositoryInterface{

  loggOut()async{}
  loggin({required String email, required String password})async{}
  suspendUser({required String userId, required String reason,required int duration})async {}
  createAccount(CreateUser data) async{}
  updateAvatar({required file, required String userId}) async{}
  updatePassword({required String idUser,required String allPassword, required String newPassword})async {}
   updateSkill({required String userId, required String skills})async{}
  updateBio(data)async{}
  followUser({ required String userToFollowId})async{}
  unFollowUser({required String userToUnfollowId })async{}

  getFollower({required String userId})async{}
  getFollowing({required String userId})async{}


}
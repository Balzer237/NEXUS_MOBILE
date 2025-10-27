
interface class UserRepositoryInterface{

  loggOut()async{}
  loggin({required String email, required String password})async{}
  getUserById({required String id})async{}
  createAccount({required String email, required String password,required String username, bio})async{}
  suspendUser({required String userId, required String reason,required int duration})async {}
  updateAvatar({required file}) async{}
  updatePassword({required String idUser,required String allPassword, required String newPassword})async {}
   updateSkill({required String userId, required String skills})async{}
  updateBio({required String newBio})async{}
  followUser({ required String userToFollowId})async{}
  unFollowUser({required String userToUnfollowId })async{}

  getFollower({required int limit, required int page})async{}
  getFollowing({required int limit, required int page})async{}

  getAllUser({required int limit,required int page})async{}
}
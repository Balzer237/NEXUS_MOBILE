interface class UserRepositoryInterface{

  createAccount(data) async{
    // TODO: implement createAccount
    throw UnimplementedError();
  }
  updateAvatar(data) async{
    // TODO: implement updateAvatar
    throw UnimplementedError();
  }
  login(data) async{
    // TODO: implement login
    throw UnimplementedError();
  }
  updatePassword(data)async {
    // TODO: implement updatePassword
    throw UnimplementedError();
  }
  updateSkill(data)async{}
  updateBio(data)async{}
  followUser(data)async{}
  unFollowUser(data)async{}

  getFollower(data)async{}
  getFollowing(data)async{}


}
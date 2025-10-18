class CreateUser{
  String username;
  String email;
  String password;
  String? avatar_url;
  String bio;
  Map<String,String>? skills;

  CreateUser({
    this.avatar_url = '',
    required this.bio,
    required this.email,
    required this.password,
    required this.username})
      :this.skills = Map();
}


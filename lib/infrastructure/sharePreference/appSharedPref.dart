import 'package:shared_preferences/shared_preferences.dart';

class AppSharedPreference{
  static final _keyToken = 'token';
  static final _keyLastMessage = 'lastMessageDate';
  static final _keyAllreadyAuth='allreadyAuth';

  static saveToken({required String token})async{
    final preference =await SharedPreferences.getInstance();
    await preference.setString(_keyToken, token);
  }
  static getToken()async{
    final preference =await SharedPreferences.getInstance();
    return await preference.getString(_keyToken);
  }
  static removerToken()async{
    final preference =await SharedPreferences.getInstance();
    await preference.remove(_keyToken);
  }
  static saveUserInfo(){

  }
  static saveLastMessageDate({required String lastDate})async {
    final preference =await SharedPreferences.getInstance();
    await preference.setString(_keyLastMessage, lastDate);
  }
  static getLastMessageDate()async {
    final preference =await SharedPreferences.getInstance();
    return await preference.getString(_keyLastMessage);
  }
  static saveAllReadyAuth({required bool value})async {
    final preference =await SharedPreferences.getInstance();
    await preference.setBool(_keyAllreadyAuth, value);
  }
  static getAllReadyAuth()async {
    final preference =await SharedPreferences.getInstance();
    return await preference.getString(_keyAllreadyAuth);
  }
}

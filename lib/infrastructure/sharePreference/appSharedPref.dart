import 'dart:convert';

import 'package:nexus_mobile1/domain/entities/userEntity.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/userSchema.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSharedPreference{
  static final _keyToken = 'token';
  static final _keyLastMessage = 'lastMessageDate';
  static final _keyAllreadyAuth='allreadyAuth';
  static final _keyUser='userIfo';

  static saveToken({required String token})async{
    final preference =await SharedPreferences.getInstance();
    await preference.setString(_keyToken, token);
  }
  static Future<String> getToken()async{
    final preference =await SharedPreferences.getInstance();
    final response=  preference.getString(_keyToken);
    return response ?? '';
  }
  static removerToken()async{
    final preference =await SharedPreferences.getInstance();
    await preference.remove(_keyToken);
  }
  static saveUserInfo(UserEntity user)async{
    final preference = await SharedPreferences.getInstance();
    await preference.setString(_keyUser, jsonEncode(user.toJson()));
  }

  static  getUserInfo()async{
    final preference = await SharedPreferences.getInstance();
    final userEncode= preference.getString(_keyUser);
    final userDecode = userEncode!=null?jsonDecode(userEncode):null;
    final response = userDecode!=null? UserEntity.fromJson(userDecode):null;
    return response;

  }
  static saveLastMessageDate({required DateTime lastDate})async {
    final preference =await SharedPreferences.getInstance();
    await preference.setString(_keyLastMessage, "${lastDate}");
  }
  static Future<DateTime> getLastMessageDate()async {
    final preference =await SharedPreferences.getInstance();
    final lasDate=  preference.getString(_keyLastMessage);
    return lasDate!=null?(DateTime.parse(lasDate)):DateTime.now();
  }
  static saveAllReadyAuth({required bool value})async {
    final preference =await SharedPreferences.getInstance();
    await preference.setBool(_keyAllreadyAuth, value);
  }
  static Future<bool> getAllReadyAuth()async {
    final preference =await SharedPreferences.getInstance();
    final response=  preference.getBool(_keyAllreadyAuth);
    return response??false ;
  }
}

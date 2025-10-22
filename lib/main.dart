import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexus_mobile1/auther/configuration/theme.dart';
import 'package:nexus_mobile1/auther/constants/appInfo.dart';
import 'package:nexus_mobile1/auther/utils/onlyneVerification.dart';
import 'package:nexus_mobile1/infrastructure/dto.dart';
import 'package:nexus_mobile1/infrastructure/repositoryImplementation/dio/chatService.dart';
import 'package:nexus_mobile1/infrastructure/repositoryImplementation/dio/dioUserRepositoryImplementation.dart';
import 'package:nexus_mobile1/infrastructure/sharePreference/appSharedPref.dart';
import 'package:nexus_mobile1/presentation/pages/homePage.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
late final DioRepositoryImplementation repositoryImplementation;
CreateUser user = new CreateUser(bio: 'moi meme', email: "kevinyemeli@gmail.com", password: '12345', username: 'kevin23');

  @override
  void initState() {

    super.initState();
    repositoryImplementation.createAccount(user);
    CheckConnectivity.subscribeToConnectionResult(onReconnexion: uploadOnConnexion());
  }
  uploadOnConnexion(){
      ChatService().handleNetworkReconnect();
      print('1111');
      ChatService().syncMessage(lastSyncDate: AppSharedPreference.getLastMessageDate());
      print('2222');
  }
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppName,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: MyHomePage(),
    );
  }
}


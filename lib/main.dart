import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexus_mobile1/auther/configuration/theme.dart';
import 'package:nexus_mobile1/auther/constants/appInfo.dart';
import 'package:nexus_mobile1/auther/utils/onlyneVerification.dart';
import 'package:nexus_mobile1/infrastructure/dto.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/objectBoxService.dart';
import 'package:nexus_mobile1/infrastructure/repositoryImplementation/dio/chatService.dart';
import 'package:nexus_mobile1/infrastructure/repositoryImplementation/dio/dioUserRepositoryImplementation.dart';
import 'package:nexus_mobile1/infrastructure/sharePreference/appSharedPref.dart';
import 'package:nexus_mobile1/presentation/pages/homePage.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nexus_mobile1/presentation/widgets/loginForm.dart';
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  ObjectBoxService.create();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
late final DioRepositoryImplementation repositoryImplementation;
ChatService chatService = ChatService();
bool isAllreadyAuth=false;

verifyAuthStatus()async{
  final result = await AppSharedPreference.getAllReadyAuth();
  setState(() {
    if(result!=null){
      isAllreadyAuth = true;
    }
    else isAllreadyAuth= false;
  });
}

@override
  void initState() {
    super.initState();
   if(isAllreadyAuth)CheckConnectivity.subscribeToConnectionResult(onReconnexion: uploadOnConnexion());
    verifyAuthStatus();
  }

  uploadOnConnexion()async{
    //chatService.initSocketConnection();
      ChatService().handleNetworkReconnect();
      print('1111');
      final lastMessageDate= await AppSharedPreference.getLastMessageDate();
      ChatService().getAllPendingMessage(after: lastMessageDate);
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
      home: isAllreadyAuth?MyHomePage():Loginform(),
      //  ,
    );
  }
}


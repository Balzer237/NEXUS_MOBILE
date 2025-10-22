import 'package:flutter/material.dart';
import 'package:nexus_mobile1/auther/constants/appInfo.dart';
import 'package:nexus_mobile1/presentation/pages/echange.dart';
import 'package:nexus_mobile1/presentation/pages/profil.dart';
import 'package:nexus_mobile1/presentation/pages/univers.dart';
import 'package:nexus_mobile1/presentation/widgets/global/bottomNavigationBar.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int currentIndex= 0;
final AllPages=[
  Univers(),
  Echange(),
  Profil(),
];
onNavigation(int index){
  currentIndex = index;
}

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text(AppName),
      ),
      body: AllPages[currentIndex],
      bottomNavigationBar: Container(
        margin: EdgeInsets.symmetric(horizontal: 20,vertical: 4),
        padding: EdgeInsets.symmetric(horizontal: 12,vertical: 8),
        decoration: BoxDecoration(
          color: Colors.transparent,
        ),
        child: Bottomnavigationbar(
          onNavigate: onNavigation,
        ),
      )
    );
  }
}

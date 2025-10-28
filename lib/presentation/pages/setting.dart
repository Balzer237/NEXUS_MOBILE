import 'package:flutter/material.dart';
import 'package:nexus_mobile1/presentation/widgets/profil/profilSection.dart';

class Setting extends StatelessWidget {
  const Setting({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SafeArea(
        child: Padding(
        padding: EdgeInsets.only(top: 16),
        child: Profilsection(),
      ),)
    );
  }
}

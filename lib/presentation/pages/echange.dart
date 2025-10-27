import 'package:flutter/material.dart';
import 'package:objectbox/objectbox.dart';

class Echange extends StatelessWidget {
  const Echange({super.key});
 final pageTitle='CHAT';
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(
           centerTitle: true,
            title: Container(
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(20)

              ),
              child: Center(child: Text(pageTitle,style: TextStyle(color: Colors.black),),),
            ),
          ),
          body: SingleChildScrollView(
            child: Padding(padding: EdgeInsets.only(bottom: 10,left: 10,right: 10)),
          ),
        )
    );
  }
}

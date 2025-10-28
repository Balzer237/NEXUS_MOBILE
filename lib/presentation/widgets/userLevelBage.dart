import 'package:flutter/material.dart';
import 'package:nexus_mobile1/domain/entities/userEntity.dart';

class Userlevelbage extends StatelessWidget {
   Userlevelbage( {super.key,required this.level});
LevelUser level;
  @override
  Widget build(BuildContext context) {
    return  Card(
        elevation: 2,
        child:Container(
          padding: EdgeInsets.symmetric(horizontal: 12,vertical: 2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Color(0xFFFFA500),
                    Color(0xFFFFD700),
                    Color(0x80FFD700)
                  ]
              )
          ),
          child: Text("${level.name}",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
          ),
        )
    );;
  }
}

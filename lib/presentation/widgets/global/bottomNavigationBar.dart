import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Bottomnavigationbar extends StatefulWidget {
   Bottomnavigationbar({super.key, required this.onNavigate});
 var onNavigate;
  @override
  State<Bottomnavigationbar> createState() => _BottomnavigationbarState();
}

class _BottomnavigationbarState extends State<Bottomnavigationbar> {


  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      onTap: (index)=>widget.onNavigate(index),
        items: [
          BottomNavigationBarItem(
            label: 'Univers',
              icon: FaIcon(FontAwesomeIcons.atom),
          ),
          BottomNavigationBarItem(
            label: 'Echanges',
            icon: Icon(Icons.messenger),
          ),
          BottomNavigationBarItem(
            label: 'Profil',
            icon: Icon(Icons.settings),
          )
        ]
    );
  }
}

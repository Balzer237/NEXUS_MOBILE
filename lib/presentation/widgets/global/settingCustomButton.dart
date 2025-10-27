
import 'package:flutter/material.dart';
class Settingcustombutton extends StatelessWidget {
   Settingcustombutton({super.key,required this.label,
     required this.onClick,
     this.icon,
     this.colorsIcon = Colors.blue,
     this.colorLabel,
   });

final IconData? icon;
final VoidCallback onClick;
final String label;
final Color? colorsIcon;
final Color? colorLabel;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClick,
      child: Card(

        child: Container(
          padding: EdgeInsets.symmetric(vertical: 10,horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16)
          ),
          
          child: Row(

            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              if(icon != null)Icon(icon,color: colorsIcon),
              SizedBox(width: 16,),
              Text(label,style: Theme.of(context).textTheme.bodyLarge,)
            ],
          ),
        ),
      )
    );
  }
}

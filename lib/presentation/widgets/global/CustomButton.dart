import 'package:flutter/material.dart';

enum ButtonSize{
  LARGE,
  MEDIUM,
  SMALL
}
enum ButtonColor{
  DANGER,
  INFO,
  SUCCESS,
  WARNING,
}
enum ButtonStyle{
  TEXT,
  SOLID,
  OUTLINE
}

class Custombutton extends StatefulWidget {
   Custombutton({super.key,
    required this.onClick,
    required this.title,
     this.isLoading,
     this.color=ButtonColor.INFO,
     this.size=ButtonSize.MEDIUM,
     this.style =ButtonStyle.SOLID,
     this.isDesabled = false
   });

  final VoidCallback onClick;
  bool isDesabled;
  final  ButtonColor? color;
  final ButtonSize? size;
  final ButtonStyle? style ;
  bool? isLoading =false;
  String title;

  @override
  State<Custombutton> createState() => _CustombuttonState();
}

class _CustombuttonState extends State<Custombutton> {
  @override
  Widget build(BuildContext context) {
     final color = widget.color == ButtonColor.DANGER?Colors.red:
      widget.color == ButtonColor.INFO?Theme.of(context).primaryColor:
      widget.color == ButtonColor.SUCCESS?Colors.green:Colors.orange;

     final  size = widget.size == ButtonSize.LARGE?
     EdgeInsets.symmetric(horizontal: 34, vertical: 18):
     widget.color == ButtonSize.MEDIUM?
     EdgeInsets.symmetric(horizontal: 24, vertical: 18):
     EdgeInsets.symmetric(horizontal: 16, vertical: 12);

    return widget.style ==ButtonStyle.SOLID?
    ElevatedButton(onPressed: ()=>widget.onClick,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        textStyle: const TextStyle(fontWeight: FontWeight.w600),
        padding:  size,
      ),
      child: Text(widget.title),):
    widget.style ==ButtonStyle.TEXT?
    TextButton(onPressed: ()=>widget.onClick,
        child: Text(widget.title),
      style: TextButton.styleFrom(
        foregroundColor: color,
        textStyle: const TextStyle(fontWeight: FontWeight.w500),
      ),
    ):
        OutlinedButton(onPressed: ()=>widget.onClick,
            child: Text(widget.title),
          style:  OutlinedButton.styleFrom(
              foregroundColor: color,
              side:  BorderSide(color: color),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(16)),
              ),
        ) );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexus_mobile1/presentation/widgets/global/CustomButton.dart';
 class CustomDialog{
     static show({
       required String title,
       required String description,
       VoidCallback? onConfirm,
       VoidCallback? onCancel,
       //required BuildContext context,
   }){
       Get.dialog(
         Dialog(
           shape: RoundedRectangleBorder(
             borderRadius: BorderRadius.circular(16),
           ),
           child: Container(
             padding: EdgeInsets.all(16),
             child: Column(
               mainAxisSize: MainAxisSize.min,
               children: [
                 Align(child: Text(title,),),
                 const SizedBox(height: 12,),
                 Text(description,textAlign: TextAlign.center,),
                 const SizedBox(height: 12,),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Custombutton(onClick: onCancel??(){}, title: "Annuler"),
                     Custombutton(onClick: onConfirm??(){}, title: "Confirmer")
                   ],
                 )
               ],
             ),
           ),
         )
       );
  }
 }

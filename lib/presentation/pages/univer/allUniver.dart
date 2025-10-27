import 'package:flutter/material.dart';
import 'package:nexus_mobile1/presentation/widgets/univerCard.dart';

import '../../../infrastructure/objectBox/schema/univerSchema.dart';
class Alluniver extends StatefulWidget {
   Alluniver({super.key});

  @override
  State<Alluniver> createState() => _AlluniverState();
}

class _AlluniverState extends State<Alluniver> {
  final List<UniverSchema> univers =[];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: univers.length,
        itemBuilder: (context,index){
        return Univercard(univer: univers[index]);
        }
    );
  }
}

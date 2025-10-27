import 'package:flutter/material.dart';
import 'package:nexus_mobile1/auther/utils/onlyneVerification.dart';
class Connectivitystatus extends StatefulWidget {
  const Connectivitystatus({super.key});

  @override
  State<Connectivitystatus> createState() => _ConnectivitystatusState();
}

class _ConnectivitystatusState extends State<Connectivitystatus> {
  late bool isOk = CheckConnectivity.isConnected;

  @override
  Widget build(BuildContext context) {
    return  Row(
      mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 12,
            width: 12,
            child: CircularProgressIndicator(strokeWidth: 2,),),
           SizedBox(width: 12,),
          Text(isOk?'Connexion... ':'En attente de reseau',style: Theme.of(context).textTheme.labelMedium,)
        ],
      );
  }
}

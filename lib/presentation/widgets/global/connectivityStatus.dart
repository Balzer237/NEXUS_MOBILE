import 'package:flutter/material.dart';
import 'package:nexus_mobile1/auther/utils/onlyneVerification.dart';
class Connectivitystatus extends StatefulWidget {
  const Connectivitystatus({super.key});

  @override
  State<Connectivitystatus> createState() => _ConnectivitystatusState();
}

class _ConnectivitystatusState extends State<Connectivitystatus> {
  late bool reseauIsOk = CheckConnectivity.isConnected;
  late bool internetIsOk = CheckConnectivity.connexionIsOk;


  @override
  Widget build(BuildContext context) {
    return  Row(
      mainAxisAlignment: MainAxisAlignment.center,
        children: [
          !internetIsOk?
          Container(
            height: 12,
            width: 12,
            child: CircularProgressIndicator(strokeWidth: 2,),):Container(),
           SizedBox(width: 12,),
          Text(reseauIsOk&&!internetIsOk?'Connexion... ':
          !reseauIsOk&&!internetIsOk?'En attente de reseau':'',
            style: Theme.of(context).textTheme.labelMedium,)
        ],
      );
  }
}

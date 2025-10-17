import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';


class CheckConnectivity{
  static bool isConnected =false;
  static late String typeConnectivity;

  static Future<dynamic>  check()async {
    var connectivityResult =await Connectivity().checkConnectivity();

    switch(connectivityResult){
      case ConnectivityResult.wifi:
        typeConnectivity ='Wifi';
        isConnected =true;
        break;
      case ConnectivityResult.mobile:
        typeConnectivity ='Mobile';
        isConnected =true;
        break;
      case ConnectivityResult.vpn:
        typeConnectivity ='Vpn';
        isConnected =true;
        break;
      case ConnectivityResult.none:
        typeConnectivity ='None';
        isConnected =false;
        break;
    }
  }

  static subscibToConnectionResult(){
    Connectivity().onConnectivityChanged.listen((ConnectivityResult result){
      if(result == ConnectivityResult.none){
        print('connected false');
        isConnected =false;
      }
      else {
        isConnected = true;
        print('connected true');
      };
    } as void Function(List<ConnectivityResult> event)?);
  }
}
import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

class CheckConnectivity {
  static bool isConnected = false; // pour verifier s'il a activer l'un entre le wifi ou donnees cellulaire
  static bool connexionIsOk=false; // pour verifier si il a bien des donnees (Mo)
  static String typeConnectivity = 'None';

  static Future<String> check() async {
    final connectivityResult = await Connectivity().checkConnectivity();

    switch (connectivityResult) {
      case ConnectivityResult.wifi:
        typeConnectivity = 'Wifi';
        isConnected = true;
        break;
      case ConnectivityResult.mobile:
        typeConnectivity = 'Mobile';
        isConnected = true;
        break;
      case ConnectivityResult.vpn:
        typeConnectivity = 'Vpn';
        isConnected = true;
        break;
      case ConnectivityResult.none:
        typeConnectivity = 'None';
        isConnected = false;
        break;

      default:
        typeConnectivity = 'None';
        isConnected = false;
        break;
    }

    return typeConnectivity;
  }

  static StreamSubscription<List<ConnectivityResult>> subscribeToConnectionResult({onReconnexion}) {
    return Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> results) {
      if (results.contains(ConnectivityResult.wifi)) {
        isConnected = true;
        typeConnectivity = 'Wifi';
        if(onReconnexion!=null){
          onReconnexion();
        }
        print('🟢 Connecté via Wi-Fi');
      } else if (results.contains(ConnectivityResult.mobile)) {
        isConnected = true;
        typeConnectivity = 'Mobile';
        if(onReconnexion!=null){
          onReconnexion();
        }
        print('🟢 Connecté via données mobiles');
      } else {
        isConnected = false;
        typeConnectivity = 'None';
      }
    });
  }

}

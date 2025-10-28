import 'dart:async';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';

class CheckConnectivity {
  static bool isConnected = false; // Vérifie si Wifi ou Data sont activés
  static bool connexionIsOk = false; // Vérifie si Internet est réellement disponible
  static String typeConnectivity = 'None';


  static Future<void> check() async {
    final connectivityResult = await Connectivity().checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.wifi)) {
      typeConnectivity = 'Wifi';
      isConnected = true;
    } else if (connectivityResult.contains(ConnectivityResult.mobile)) {
      typeConnectivity = 'Mobile';
      isConnected = true;
    } else if (connectivityResult.contains(ConnectivityResult.vpn)) {
      typeConnectivity = 'Vpn';
      isConnected = true;
    } else {
      typeConnectivity = 'None';
      isConnected = false;
      connexionIsOk = false;
      return;
    }

    connexionIsOk = await _pingInternet();
  }

  static Future<bool> _pingInternet() async {
    try {
      final result = await Future.any([
        InternetAddress.lookup('google.com'),
        Future.delayed(const Duration(seconds: 60), () => throw TimeoutException('timeout')),
      ]);

      if (result.isNotEmpty && result.first.rawAddress.isNotEmpty) {
        return true;
      } else {
        return false;
      }
    } on SocketException {
      return false;
    } on TimeoutException {
      return false;
    }
  }

  static StreamSubscription<List<ConnectivityResult>> subscribeToConnectionResult({
    void Function()? onReconnexion,
  }) {
    return Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> results) async {
      // On attend la vérification complète : type + ping
      await Future.wait([check()]);

      if (isConnected && connexionIsOk) {
        print('🟢 Connecté à Internet via $typeConnectivity');
        if (onReconnexion != null) onReconnexion();
      } else if (isConnected && !connexionIsOk) {
        print('🟡 Connecté via $typeConnectivity mais sans Internet réel');
        if (onReconnexion != null) onReconnexion();
      } else {
        print(' Déconnecté');
      }
    });
  }
}

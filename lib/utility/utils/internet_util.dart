import 'dart:async';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';

class InternetUtil {
  static InternetUtil? _instance;
  Connectivity connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? subscription;

  factory InternetUtil.getInstance() {
    _instance ??= InternetUtil._();
    return _instance!;
  }

  InternetUtil._();

  Future<bool> isInternetConnected() async {
    var connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult.contains( ConnectivityResult.mobile)) {
      return true;
    } else if (connectivityResult.contains(ConnectivityResult.wifi)) {
      return true;
    }
    return false;
  }


  Future<bool> isInternetConnecting() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        return true;
      }
    } on SocketException catch (_) {
      return false;
    }
    return false;
  }

  Future<bool>? checkConnectivity() {
    // Subscribe to the connectivity change
    subscription =
        connectivity.onConnectivityChanged.listen((List<ConnectivityResult> result) {
      getConnectionValue(result);
    });
    return null;
  }

  bool getConnectionValue(var connectivityResult) {
    bool status = false;
    switch (connectivityResult) {
      case ConnectivityResult.mobile:
        status = true;
        break;
      case ConnectivityResult.wifi:
        status = true;
        break;
      case ConnectivityResult.none:
        status = true;
        break;
      default:
        status = false;
        break;
    }
    return status;
  }
}

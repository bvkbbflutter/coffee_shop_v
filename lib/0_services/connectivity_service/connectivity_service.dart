import 'package:connectivity_plus/connectivity_plus.dart';

class MyConnectivityService{
  static Future<String> checkNetworkType() async {
    var connectivityResult = await Connectivity().checkConnectivity();
    if (connectivityResult == ConnectivityResult.mobile) {
      print('Connected to Mobile Data');
      return "mobile";
    } else if (connectivityResult == ConnectivityResult.wifi) {
      print('Connected to WiFi');
      return "wifi";
    } else {
      print('No Internet Connection');
      return '';
    }
  }

  static Future<bool> isConnectedToInternet() async {
    var connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult == ConnectivityResult.mobile || connectivityResult == ConnectivityResult.wifi) {
      return true; // Connected to either mobile data or Wi-Fi
    } else {
      return false; // No connection
    }
  }
}
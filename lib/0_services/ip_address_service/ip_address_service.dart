import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:network_info_plus/network_info_plus.dart';

class MyIpAddressService{
  static Future<String> getLocalIpAddress()async {
    final info = NetworkInfo();
    final wifiIP = await info.getWifiIP();
    return wifiIP ?? "";
  }

  static Future<String> getPublicIpAddress() async {
    try {
      final response = await http.get(Uri.parse('https://api.ipify.org?format=json'));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['ip'];
      } else {
        print('Failed to get IP address');
      }
    } catch (e) {
      print('Error: $e');
    }
    return "";
  }
}
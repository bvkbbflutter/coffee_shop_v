import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:coffee_shop_v/0_services/connectivity_service/connectivity_service.dart';
import 'package:coffee_shop_v/0_services/device_info_service/device_info_global.dart';
import 'package:coffee_shop_v/0_services/ip_address_service/ip_address_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:network_info_plus/network_info_plus.dart';

class MyCloudFirestore{

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final NetworkInfo _networkInfo = NetworkInfo();
  
  
  Future<void> storeDeviceInfoAndToken({required String? token, required String email, required String uid, required BuildContext context}) async {
    // _deviceInfoPlugin.androidInfo.
    // Replace with your user ID or other unique identifier
    try{
      String uniqueDocumentId = "${MyDeviceInfo.androidDeviceInfo.hardware}_${MyDeviceInfo.androidDeviceInfo.model}";
      String userId = "${email.split('@')[0]}_$uid";
      Map<String, dynamic> ipAddressDetails = await _getIpAddress();
      Map<String, dynamic>? locationDetails = await _getLocationDetails();
      _firestore.collection('users')
      .doc(userId)
      .collection('devices_loggedIn')
      .doc(uniqueDocumentId)
      .set({
        'fcm_token': token,
        'login_status': true,
        'ip_address_details': ipAddressDetails,
        'location_details': locationDetails,
        'device_info': Platform.isAndroid ? MyDeviceInfo.androidDeviceInfo.toMap() : MyDeviceInfo.iosDeviceInfo.toString(),
      }, SetOptions(merge: true,));
    }catch(e){
      print("Firebase Device Info Storage Exception : \n$e");
    }
  }


  String ipAddress = "";
  Future<Map<String, dynamic>> _getIpAddress() async {
    Map<String, dynamic> ipAddressDetails = {};
    if (await MyConnectivityService.checkNetworkType() == "wifi"){
      ipAddress = await MyIpAddressService.getLocalIpAddress();
      ipAddressDetails['ip_address'] = ipAddress;
      ipAddressDetails['network_type'] = "private";
      ipAddressDetails['connected_to'] = "Wifi Network";
    } else if (await MyConnectivityService.checkNetworkType() == "mobile"){
      ipAddress = await MyIpAddressService.getPublicIpAddress();
      ipAddressDetails['ip_address'] = ipAddress;
      ipAddressDetails['network_type'] = "public";
      ipAddressDetails['connected_to'] = "Mobile Network";
    } else{
      ipAddressDetails['ip_address'] = "Unknown";
      ipAddressDetails['network_type'] = "No internet connection";
      ipAddressDetails['connected_to'] = "";
    }
    return ipAddressDetails;
  }

/// for fetching the location details
  Future<Map<String, dynamic>?> _getLocationDetails() async {
    // Replace with your IP address
    final Map<String, dynamic> location_details = {};
    final Map<String, dynamic>? locationData = await _getLocationByIp(ipAddress);
    location_details['ip_address'] = "${locationData!['ip']}";
    location_details['City'] = "${locationData['city']}";
    location_details['Region'] = "${locationData['region']}";
    location_details['Country'] = "${locationData['country']}";
    location_details['Location'] = "${locationData['loc']}";

    if (locationData != null) {
      print('IP Address: ${locationData['ip']}');
      print('City: ${locationData['city']}');
      print('Region: ${locationData['region']}');
      print('Country: ${locationData['country']}');
      print('Location: ${locationData['loc']}'); // Latitude and Longitude
    }
    return location_details;
  }


  /// method for getting the location by ip
  Future<Map<String, dynamic>?> _getLocationByIp(String ipAddress) async {
    try {
      final response = await http.get(Uri.parse('https://ipinfo.io/$ipAddress/json?token=f25f03eb261c62'));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        print('Failed to get location data');
        return null;
      }
    } catch (e) {
      print('Error: $e');
    }
    return null;
  }
}
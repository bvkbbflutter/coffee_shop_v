// import 'dart:convert';
// import 'dart:io';

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:network_info_plus/network_info_plus.dart';

// import '../connectivity_service/connectivity_service.dart';
// import '../device_info_service/device_info_global.dart';
// import '../ip_address_service/ip_address_service.dart';
// import '../navigation_service/navigation_service.dart';

// class NotificationService {
//   final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
//   final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

//   Future<void> initialize() async {
//     // Initialize Firebase Messaging
//     await _initializeFirebaseMessaging();

//     // Initialize Flutter Local Notifications
//     await _initializeLocalNotifications();

//     // Create Notification Channel
//     await _createNotificationChannel();

//     // Request Notification Permissions
//     await _requestNotificationPermissions();

//     // Listen for foreground messages
//     FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

//     // Listen for background or terminated state messages
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       _handleNotificationClick(message.data['route']);
//     });
//   }

//   Future<void> _initializeFirebaseMessaging() async {
//     String? token = await _firebaseMessaging.getToken();
//     print("TOKEN : $token");
//     _storeDeviceInfoAndToken(token);
//   }

//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//   final NetworkInfo _networkInfo = NetworkInfo();
//   Future<void> _storeDeviceInfoAndToken(String? token) async {
//     // _deviceInfoPlugin.androidInfo.
//     // Replace with your user ID or other unique identifier
//     try{
//       String uniqueDocumentId = "${MyDeviceInfo.androidDeviceInfo.hardware}_${MyDeviceInfo.androidDeviceInfo.model}";
//       String userId = "${_auth.currentUser!.email!.split('@')[0]}_${_auth.currentUser!.uid}";
//       Map<String, dynamic> ip_address_details = await _getIpAddress();
//       Map<String, dynamic>? locationDetails = await _getLocationDetails();
//       _firestore.collection('users')
//       .doc(userId)
//       .collection('devices_loggedIn')
//       .doc(uniqueDocumentId)
//       .set({
//         'fcm_token': token,
//         'login_status': true,
//         'ip_address_details': ip_address_details,
//         'location_details': locationDetails,
//         'device_info': Platform.isAndroid ? MyDeviceInfo.androidDeviceInfo.toMap() : MyDeviceInfo.iosDeviceInfo.toString(),
//       }, SetOptions(merge: true,));
//     }catch(e){
//       print("Firebase Device Info Storage Exception : \n$e");
//     }
//   }




//   /// for fetching the location details
//   Future<Map<String, dynamic>?> _getLocationDetails() async {
//     // Replace with your IP address
//     final Map<String, dynamic> location_details = {};
//     final Map<String, dynamic>? locationData = await _getLocationByIp(ipAddress);
//     location_details['ip_address'] = "${locationData!['ip']}";
//     location_details['City'] = "${locationData['city']}";
//     location_details['Region'] = "${locationData['region']}";
//     location_details['Country'] = "${locationData['country']}";
//     location_details['Location'] = "${locationData['loc']}";

//     if (locationData != null) {
//       print('IP Address: ${locationData['ip']}');
//       print('City: ${locationData['city']}');
//       print('Region: ${locationData['region']}');
//       print('Country: ${locationData['country']}');
//       print('Location: ${locationData['loc']}'); // Latitude and Longitude
//     }
//     return location_details;
//   }
// /// method for getting the location by ip
// Future<Map<String, dynamic>?> _getLocationByIp(String ipAddress) async {
//   try {
//     final response = await http.get(Uri.parse('https://ipinfo.io/$ipAddress/json?token=f25f03eb261c62'));
//     if (response.statusCode == 200) {
//       return jsonDecode(response.body);
//     } else {
//       print('Failed to get location data');
//       return null;
//     }
//   } catch (e) {
//     print('Error: $e');
//   }
//   return null;
// }

//   Future<void> _initializeLocalNotifications() async {
//     const AndroidInitializationSettings initializationSettingsAndroid =
//         AndroidInitializationSettings('@mipmap/ic_launcher');
//     final DarwinInitializationSettings initializationSettingsIOS = DarwinInitializationSettings();
//     final InitializationSettings initializationSettings = InitializationSettings(
//       android: initializationSettingsAndroid,
//       iOS: initializationSettingsIOS,
//     );

//     await _flutterLocalNotificationsPlugin.initialize(
//       initializationSettings,
//       onDidReceiveNotificationResponse: (NotificationResponse response) async {
//         if (response.payload != null) {
//           _handleNotificationClick(response.payload!);
//         }
//       },
//     );
//   }

//   Future<void> _createNotificationChannel() async {
//     const AndroidNotificationChannel channel = AndroidNotificationChannel(
//       'your_channel_id',
//       'your_channel_name',
//       description: 'your_channel_description',
//       importance: Importance.high,
//     );

//     await _flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
//         ?.createNotificationChannel(channel);
//   }

//   Future<void> _requestNotificationPermissions() async {
//     NotificationSettings settings = await _firebaseMessaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//     );

//     if (settings.authorizationStatus == AuthorizationStatus.authorized) {
//       print('User granted permission');
//     } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
//       print('User granted provisional permission');
//     } else {
//       print('User declined or has not accepted permission');
//     }
//   }

//   void _handleForegroundMessage(RemoteMessage message) {
//     RemoteNotification? notification = message.notification;
//     AndroidNotification? android = message.notification?.android;
//     if (notification != null && android != null) {
//       _flutterLocalNotificationsPlugin.show(
//         notification.hashCode,
//         notification.title,
//         notification.body,
//         const NotificationDetails(
//           android: AndroidNotificationDetails(
//             'your_channel_id',
//             'your_channel_name',
//             channelDescription: 'your_channel_description',
//             importance: Importance.max,
//             priority: Priority.high,
//             showWhen: false,
//             icon: '@mipmap/ic_launcher',
//           ),
//         ),
//         payload: message.data['route'],
//       );
//     }
//   }

//   void _handleNotificationClick(String payload) {
//     if (payload == 'scanner') {
//       Navigator.of(NavigationService.navigatorKey.currentContext!).pushNamed('/$payload');
//     } else if (payload == 'deviceInfo') {
//       Navigator.of(NavigationService.navigatorKey.currentContext!).pushNamed('/$payload');
//     } else if (payload == 'settings') {
//       Navigator.of(NavigationService.navigatorKey.currentContext!).pushNamed('/$payload');
//     }
//   }
// }

import 'dart:io';

import 'package:device_info/device_info.dart';

import 'device_info_model.dart';

class MyDeviceInfo{
  static MyAndroidDeviceInfoModel androidDeviceInfo = MyAndroidDeviceInfoModel();
  static MyIosDeviceInfoModel iosDeviceInfo = MyIosDeviceInfoModel();

  final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
  Map<String, dynamic> _deviceData = {};
  void getDeviceInfo() async {
    try {
      if (Platform.isIOS) {
        final iosInfo = await deviceInfoPlugin.iosInfo;
        _deviceData = {
          'name': iosInfo.name,
          'systemName': iosInfo.systemName,
          'systemVersion': iosInfo.systemVersion,
          'model': iosInfo.model,
          'identifierForVendor': iosInfo.identifierForVendor,
        };
        MyIosDeviceInfoModel iosDeviceInfoModel = MyIosDeviceInfoModel.fromJson(_deviceData);
        iosDeviceInfo = iosDeviceInfoModel;
      } else if (Platform.isAndroid) {
        // Theme.of(context).platform
        final AndroidDeviceInfo androidInfo = await deviceInfoPlugin.androidInfo;
        _deviceData = {
          'brand': androidInfo.brand,
          'hardware': androidInfo.hardware,
          'model': androidInfo.model,
          'baseOs': androidInfo.version.baseOS,
          'codename': androidInfo.version.codename,
          'androidVersion': androidInfo.version.release,
          'baseBrandVersion': androidInfo.version.incremental,
          'previewSdkInt': "${androidInfo.version.previewSdkInt}",
          'knoxApiLevel': androidInfo.version.sdkInt,
          'securityPatch': androidInfo.version.securityPatch,
          'isPhysicalDevice': androidInfo.isPhysicalDevice,
        };
        MyAndroidDeviceInfoModel androidDeviceInfoModel = MyAndroidDeviceInfoModel.fromJson(_deviceData);
        androidDeviceInfo = androidDeviceInfoModel;
      }
    } catch (e) {
      print('Error retrieving device info: $e');
    }
    print("${MyDeviceInfo.androidDeviceInfo}");
  }
}
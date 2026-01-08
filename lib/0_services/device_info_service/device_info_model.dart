class MyAndroidDeviceInfoModel {
  String androidVersion = "";
  String baseBrandVersion = "";
  String baseOs = "";
  String brand = "";
  String codename = "";
  String hardware = "";
  bool isPhysicalDevice = false;
  String knoxApiLevel = "";
  String model = "";
  String securityPatch = "";


  MyAndroidDeviceInfoModel();
  factory MyAndroidDeviceInfoModel.fromJson(Map<String, dynamic> json) {
    MyAndroidDeviceInfoModel obj = MyAndroidDeviceInfoModel();
    obj.androidVersion=  "${json['androidVersion']}"??"";
    obj.baseBrandVersion=  json['baseBrandVersion']??"";
    obj.baseOs=  json['baseOs']??"";
    obj.brand=  json['brand']??"";
    obj.codename=  json['codename']??"";
    obj.hardware=  json['hardware']??"";
    obj.isPhysicalDevice=  json['isPhysicalDevice']??"";
    obj.knoxApiLevel=  "${json['knoxApiLevel']}" ??"";
    obj.model=  json['model']??"";
    obj.securityPatch=  json['securityPatch']??"";
    return obj;
  }

  Map<String, dynamic> toMap() {
    return {
      'androidVersion': androidVersion,
      'baseBrandVersion': baseBrandVersion,
      'baseOs': baseOs,
      'brand': brand,
      'codename': codename,
      'hardware': hardware,
      'isPhysicalDevice': isPhysicalDevice,
      'knoxApiLevel': knoxApiLevel,
      'model': model,
      'securityPatch': securityPatch,
    };
  }
}

class MyIosDeviceInfoModel{
  String name = "";
  String systemName = "";
  String systemVersion = "";
  String model = "";
  String identifierForVendor = "";
  MyIosDeviceInfoModel();
  factory MyIosDeviceInfoModel.fromJson(Map<String, dynamic> json) {
    MyIosDeviceInfoModel obj = MyIosDeviceInfoModel();
    obj.name=  json['name']??"";
    obj.systemName=  json['systemName']??"";
    obj.systemVersion=  json['systemVersion']??"";
    obj.model=  json['model']??"";
    obj.identifierForVendor=  json['identifierForVendor']??"";
    return obj;
  }
}
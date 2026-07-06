import 'package:get/get.dart';
import 'package:wecare/core/services/internet_service.dart';
import 'package:wecare/core/services/location_service.dart';
import '../core/services/firestore_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(FirestoreService(), permanent: true);
    Get.put(LocationService(), permanent: true);
    Get.put(InternetService(), permanent: true);
  }
}

// ignore_for_file: avoid_print

import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hive/hive.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:path_provider/path_provider.dart';

import '../../features/nurse/repositories/nurse_repository.dart';
import '../../firebase_options.dart';
import 'location_service.dart';
import 'offline_queue_service.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

Future<void> initializeService() async {
  final service = FlutterBackgroundService();

  const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'wecare_background',
    'WeCare Background Service',
    description: 'Background location tracking',
    importance: Importance.low,
  );

  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >()
      ?.createNotificationChannel(channel);

  await service.configure(
    androidConfiguration: AndroidConfiguration(
      onStart: onStart,
      autoStart: true,
      autoStartOnBoot: true,
      isForegroundMode: true,
      notificationChannelId: 'wecare_background',
      initialNotificationTitle: 'WeCare',
      initialNotificationContent: 'Tracking location every 60 seconds',
      foregroundServiceNotificationId: 100,
    ),
    iosConfiguration: IosConfiguration(),
  );
}

@pragma('vm:entry-point')
Future<void> onStart(ServiceInstance service) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final appDir = await getApplicationDocumentsDirectory();
  Hive.init(appDir.path);

  if (service is AndroidServiceInstance) {
    service.setAsForegroundService();
  }

  final locationService = LocationService();
  final nurseRepository = NurseRepository();
  final queueService = OfflineQueueService();

  /// Persistent App Box
  final appBox = await Hive.openBox("app_data");

  int backgroundUploadCount = appBox.get(
    "backgroundUploadCount",
    defaultValue: 0,
  );

  service.on("stopService").listen((event) {
    service.stopSelf();
  });

  Timer.periodic(const Duration(seconds: 60), (timer) async {
    try {
      if (service is AndroidServiceInstance) {
        service.setForegroundNotificationInfo(
          title: "WeCare",
          content: "Tracking every 60 sec • Updates: $backgroundUploadCount",
        );
      }

      final position = await locationService.getCurrentLocation();

      final location = {
        "nurseId": "nurse_001",
        "latitude": position.latitude,
        "longitude": position.longitude,
        "timestamp": DateTime.now().millisecondsSinceEpoch,
      };

      final hasInternet = await InternetConnection().hasInternetAccess;

      if (hasInternet) {
        /// Flush queued locations
        await queueService.flushQueue((item) async {
          await nurseRepository.updateLocation(
            nurseId: item["nurseId"],
            latitude: item["latitude"],
            longitude: item["longitude"],
          );

          backgroundUploadCount++;

          await appBox.put("backgroundUploadCount", backgroundUploadCount);

          print("Queued location uploaded");
        });

        /// Upload current location
        await nurseRepository.updateLocation(
          nurseId: location["nurseId"] as String,
          latitude: location["latitude"] as double,
          longitude: location["longitude"] as double,
        );

        backgroundUploadCount++;

        await appBox.put("backgroundUploadCount", backgroundUploadCount);

        print("Background upload count : $backgroundUploadCount");
      } else {
        await queueService.addLocation(location);

        print("Offline Queue Size : ${await queueService.pendingCount()}");
      }
    } catch (e) {
      print("Background Error : $e");
    }
  });
}

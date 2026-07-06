import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class InternetService extends GetxService {
  final isConnected = true.obs;

  late StreamSubscription subscription;

  @override
  void onInit() {
    super.onInit();

    subscription = InternetConnection().onStatusChange.listen((status) {
      final connected = status == InternetStatus.connected;

      if (connected == isConnected.value) return;

      isConnected.value = connected;

      if (!connected) {
        if (Get.isSnackbarOpen) Get.closeCurrentSnackbar();

        Get.rawSnackbar(
          messageText: const Text(
            "⚠ No Internet Connection",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          backgroundColor: Colors.red,
          snackPosition: SnackPosition.TOP,
          margin: const EdgeInsets.only(
            left: 20,
            right: 20,
            top: 30, // approximately 20% down on most phones
          ),
          borderRadius: 15,
          duration: const Duration(days: 1),
          isDismissible: false,
        );
      } else {
        if (Get.isSnackbarOpen) Get.closeCurrentSnackbar();

        Get.rawSnackbar(
          messageText: const Text(
            "✅ Internet Connected",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          backgroundColor: Colors.green,
          snackPosition: SnackPosition.TOP,
          margin: const EdgeInsets.only(left: 20, right: 20, top: 30),
          borderRadius: 15,
          duration: const Duration(seconds: 2),
        );
      }
    });
  }

  @override
  void onClose() {
    subscription.cancel();
    super.onClose();
  }
}

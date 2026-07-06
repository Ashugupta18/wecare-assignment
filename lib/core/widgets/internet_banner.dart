import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../services/internet_service.dart';

class InternetBanner extends StatelessWidget {
  const InternetBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final service = Get.find<InternetService>();

    return Obx(() {
      if (service.isConnected.value) {
        return const SizedBox();
      }

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        color: Colors.red.shade600,
        child: const Row(
          children: [
            Icon(Icons.wifi_off, color: Colors.white),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                "No Internet Connection\nTrying to reconnect...",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}

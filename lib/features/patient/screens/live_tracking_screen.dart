import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../controllers/patient_controller.dart';

class LiveTrackingScreen extends GetView<PatientController> {
  const LiveTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Track Nurse"), centerTitle: true),
      body: Obx(
        () => Stack(
          children: [
            GoogleMap(
              initialCameraPosition: CameraPosition(
                target: controller.nursePosition.value,
                zoom: 16,
              ),
              myLocationEnabled: true,
              myLocationButtonEnabled: true,
              onMapCreated: (mapController) {
                controller.mapController = mapController;
              },
              markers: {
                Marker(
                  markerId: const MarkerId("nurse"),
                  position: controller.nursePosition.value,
                  infoWindow: const InfoWindow(
                    title: "Assigned Nurse",
                    snippet: "On the way",
                  ),
                ),
              },
            ),

            Positioned(
              bottom: 20,
              left: 20,
              right: 20,
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Assigned Nurse",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Text("Name : Sarah Johnson"),

                      const Text("Status : On the Way"),

                      const Text("ETA : 12 mins"),

                      const SizedBox(height: 15),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            // We'll add Call Nurse functionality later
                          },
                          icon: const Icon(Icons.call),
                          label: const Text("Call Nurse"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

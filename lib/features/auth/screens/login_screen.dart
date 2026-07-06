import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../controllers/auth_controller.dart';

class LoginScreen extends GetView<AuthController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 30),

              Container(
                height: 90,
                width: 90,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const Icon(
                  Icons.local_hospital_rounded,
                  color: Colors.white,
                  size: 45,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "WeCare",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: AppColors.text,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Healthcare Coordination Platform",
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.grey, fontSize: 16),
              ),

              const SizedBox(height: 35),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Choose Your Role",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.text,
                  ),
                ),
              ),

              const SizedBox(height: 18),

              Column(
                children: [
                  _roleCard(
                    title: "Doctor",
                    subtitle: "Manage appointments & patients",
                    icon: Icons.medical_services,
                  ),
                  _roleCard(
                    title: "Nurse",
                    subtitle: "Track home visits",
                    icon: Icons.local_hospital,
                  ),
                  _roleCard(
                    title: "Patient",
                    subtitle: "Track your appointment",
                    icon: Icons.person,
                  ),
                ],
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    switch (controller.selectedRole.value) {
                      case "Doctor":
                        Get.toNamed(AppRoutes.doctorDashboard);
                        break;

                      case "Patient":
                        Get.toNamed(AppRoutes.patientDashboard);
                        break;

                      case "Nurse":
                        Get.toNamed(AppRoutes.nurseDashboard);
                        break;

                      default:
                        Get.snackbar(
                          "Role Required",
                          "Please select your role",
                          backgroundColor: Colors.red,
                          colorText: Colors.white,
                        );
                    }
                  },
                  child: const Text(
                    "Continue",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }

  Widget _roleCard({
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    return Obx(
      () => GestureDetector(
        onTap: () => controller.selectRole(title),
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: controller.selectedRole.value == title
                ? AppColors.primary.withOpacity(.08)
                : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: controller.selectedRole.value == title
                  ? AppColors.primary
                  : Colors.grey.shade300,
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.all(15),
            leading: CircleAvatar(
              radius: 26,
              backgroundColor: AppColors.primary.withOpacity(.12),
              child: Icon(icon, color: AppColors.primary),
            ),
            title: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
            ),
            subtitle: Text(subtitle),
            trailing: controller.selectedRole.value == title
                ? const Icon(Icons.check_circle, color: AppColors.primary)
                : const Icon(Icons.arrow_forward_ios_rounded, size: 18),
          ),
        ),
      ),
    );
  }
}

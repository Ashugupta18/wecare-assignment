import 'package:get/get.dart';
import 'package:wecare/features/auth/bindings/auth_binding.dart';
import 'package:wecare/features/doctor/bindings/appointment_detail_binding.dart';
import 'package:wecare/features/doctor/bindings/doctor_binding.dart';
import 'package:wecare/features/doctor/screens/appointment_detail_screen.dart';
import 'package:wecare/features/nurse/bindings/nurse_binding.dart';
import 'package:wecare/features/patient/bindings/patient_binding.dart';
import 'package:wecare/features/patient/screens/live_tracking_screen.dart';

import '../features/auth/screens/login_screen.dart';
import '../features/doctor/screens/dashboard_screen.dart';
import '../features/nurse/screens/dashboard_screen.dart';
import '../features/patient/screens/dashboard_screen.dart';
import '../features/splash/screens/splash_screen.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),

    GetPage(
      name: AppRoutes.patientDashboard,
      page: () => const PatientDashboard(),
      binding: PatientBinding(),
    ),

    GetPage(
      name: AppRoutes.nurseDashboard,
      page: () => const NurseDashboard(),
      binding: NurseBinding(),
    ),

    GetPage(
      name: AppRoutes.login,
      page: () => const LoginScreen(),
      binding: AuthBinding(),
    ),

    GetPage(
      name: AppRoutes.doctorDashboard,
      page: () => const DoctorDashboard(),
      binding: DoctorBinding(),
    ),

    GetPage(
      name: AppRoutes.appointmentDetail,
      page: () => const AppointmentDetailScreen(),
      binding: AppointmentDetailBinding(),
    ),

    GetPage(
      name: AppRoutes.liveTracking,
      page: () => const LiveTrackingScreen(),
    ),
  ];
}

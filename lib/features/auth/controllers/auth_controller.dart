import 'package:get/get.dart';

class AuthController extends GetxController {
  final selectedRole = ''.obs;

  void selectRole(String role) {
    selectedRole.value = role;
  }
}

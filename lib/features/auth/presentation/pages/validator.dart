import 'package:get/get.dart';

abstract class Validator {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'email_required'.tr;
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return 'invalid_email'.tr;
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'password_required'.tr;
    if (value.length < 6) return 'password_too_short'.tr;
    return null;
  }
}

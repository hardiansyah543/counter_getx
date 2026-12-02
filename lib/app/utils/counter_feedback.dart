import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

/// Helper UI yang dipakai kedua controller.
/// Seluruh method di sini TIDAK membutuhkan BuildContext.
class CounterFeedback {
  CounterFeedback._();

  /// Snackbar ucapan selamat saat counter kelipatan 10.
  static void showMilestone(int value) {
    Get.snackbar(
      'Selamat! 🎉',
      'Counter sudah mencapai $value',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  /// Dialog konfirmasi sebelum reset.
  static void confirmReset(VoidCallback onConfirm) {
    Get.defaultDialog(
      title: 'Konfirmasi',
      middleText: 'Yakin reset?',
      textConfirm: 'Ya',
      textCancel: 'Batal',
      onConfirm: () {
        onConfirm();
        Get.back();
      },
      onCancel: () {},
    );
  }
}

import 'package:get/get.dart';

import '../utils/counter_feedback.dart';

/// Versi REACTIVE: nilai memakai `.obs`, UI diperbarui otomatis lewat Obx.
class CounterController extends GetxController {
  final count = 0.obs;

  @override
  void onInit() {
    super.onInit();
    print('Counter dimulai');
  }

  @override
  void onClose() {
    print('Counter ditutup');
    super.onClose();
  }

  void increment() {
    count.value++;
    _checkMilestone();
  }

  void decrement() {
    // Angka tidak boleh minus
    if (count.value > 0) {
      count.value--;
    }
  }

  void reset() {
    count.value = 0;
  }

  void _checkMilestone() {
    final value = count.value;
    if (value > 0 && value % 10 == 0) {
      CounterFeedback.showMilestone(value);
    }
  }
}

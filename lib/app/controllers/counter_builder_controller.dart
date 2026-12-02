import 'package:get/get.dart';

import '../utils/counter_feedback.dart';

/// Versi MANUAL: nilai biasa (bukan .obs), UI diperbarui hanya
/// ketika kita memanggil update() secara manual.
class CounterBuilderController extends GetxController {
  int count = 0;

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
    count++;
    update(); // wajib: tanpa ini UI tidak berubah
    _checkMilestone();
  }

  void decrement() {
    // Angka tidak boleh minus
    if (count > 0) {
      count--;
      update();
    }
  }

  void reset() {
    count = 0;
    update();
  }

  void _checkMilestone() {
    if (count > 0 && count % 10 == 0) {
      CounterFeedback.showMilestone(count);
    }
  }
}

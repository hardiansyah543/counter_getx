import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/counter_buttons.dart';
import '../../widgets/counter_display.dart';
import '../controllers/counter_builder_controller.dart';
import '../utils/counter_feedback.dart';

// PERBANDINGAN OBX vs GETBUILDER:
// - Obx: butuh variabel .obs; UI update OTOMATIS saat .value berubah.
//        Granular: hanya widget di dalam Obx yang rebuild.
// - GetBuilder: variabel biasa; UI TIDAK update sendiri. Controller
//        wajib memanggil update() manual. Lebih ringan dan cocok bila
//        tidak perlu reaktivitas per-variabel, tapi mudah lupa update().

class CounterGetBuilderPage extends GetView<CounterBuilderController> {
  const CounterGetBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aplikasi Counter (GetBuilder)'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Widget ini hanya di-build ulang saat update() dipanggil.
            GetBuilder<CounterBuilderController>(
              builder: (c) => CounterDisplay(count: c.count),
            ),
            const SizedBox(height: 32),
            CounterButtons(
              onAdd: controller.increment,
              onSubtract: controller.decrement,
              onReset: () => CounterFeedback.confirmReset(controller.reset),
            ),
          ],
        ),
      ),
    );
  }
}

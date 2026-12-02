import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/counter_buttons.dart';
import '../../widgets/counter_display.dart';
import '../controllers/counter_controller.dart';
import '../utils/counter_feedback.dart';

class CounterObxPage extends GetView<CounterController> {
  const CounterObxPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aplikasi Counter (Obx)'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Hanya bagian ini yang rebuild saat count berubah.
            Obx(() => CounterDisplay(count: controller.count.value)),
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

import 'package:get/get.dart';

import '../controllers/counter_builder_controller.dart';
import '../controllers/counter_controller.dart';

/// Binding untuk versi Obx (reactive).
class CounterObxBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CounterController>(() => CounterController());
  }
}

/// Binding untuk versi GetBuilder (manual update).
class CounterBuilderBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CounterBuilderController>(() => CounterBuilderController());
  }
}

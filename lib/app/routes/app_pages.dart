import 'package:get/get.dart';

import '../bindings/counter_bindings.dart';
import '../pages/counter_getbuilder_page.dart';
import '../pages/counter_obx_page.dart';
import '../pages/home_page.dart';
import 'app_routes.dart';

abstract class AppPages {
  static final pages = <GetPage>[
    GetPage(name: AppRoutes.home, page: () => const HomePage()),
    GetPage(
      name: AppRoutes.obx,
      page: () => const CounterObxPage(),
      binding: CounterObxBinding(),
    ),
    GetPage(
      name: AppRoutes.getBuilder,
      page: () => const CounterGetBuilderPage(),
      binding: CounterBuilderBinding(),
    ),
  ];
}

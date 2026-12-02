import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../routes/app_routes.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aplikasi Counter'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton(
              onPressed: () => Get.toNamed(AppRoutes.obx),
              child: const Text('Versi Obx (.obs)'),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => Get.toNamed(AppRoutes.getBuilder),
              child: const Text('Versi GetBuilder (update())'),
            ),
          ],
        ),
      ),
    );
  }
}

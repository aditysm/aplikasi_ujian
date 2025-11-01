import 'package:get/get.dart';

import '../controllers/detil_ujian_controller.dart';

class DetilUjianBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DetilUjianController>(
      () => DetilUjianController(),
    );
  }
}

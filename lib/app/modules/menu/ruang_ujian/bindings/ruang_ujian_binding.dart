import 'package:get/get.dart';

import '../controllers/ruang_ujian_controller.dart';

class RuangUjianBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RuangUjianController>(
      () => RuangUjianController(),
    );
  }
}

import 'package:get/get.dart';

import '../controllers/soal_ujian_controller.dart';

class SoalUjianBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SoalUjianController>(
      () => SoalUjianController(),
    );
  }
}

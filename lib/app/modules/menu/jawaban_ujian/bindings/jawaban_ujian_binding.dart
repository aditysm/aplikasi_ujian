import 'package:get/get.dart';

import '../controllers/jawaban_ujian_controller.dart';

class JawabanUjianBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JawabanUjianController>(
      () => JawabanUjianController(),
    );
  }
}

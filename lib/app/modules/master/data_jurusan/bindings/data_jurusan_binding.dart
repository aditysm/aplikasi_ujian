import 'package:get/get.dart';

import '../controllers/data_jurusan_controller.dart';

class DataJurusanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DataJurusanController>(
      () => DataJurusanController(),
    );
  }
}

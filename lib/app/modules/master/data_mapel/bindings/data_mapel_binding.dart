import 'package:get/get.dart';

import '../controllers/data_mapel_controller.dart';

class DataMapelBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DataMapelController>(
      () => DataMapelController(),
    );
  }
}

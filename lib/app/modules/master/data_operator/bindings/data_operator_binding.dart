import 'package:get/get.dart';

import '../controllers/data_operator_controller.dart';

class DataOperatorBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DataOperatorController>(
      () => DataOperatorController(),
    );
  }
}

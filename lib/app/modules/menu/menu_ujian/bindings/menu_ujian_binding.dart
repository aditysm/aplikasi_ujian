import 'package:get/get.dart';

import '../controllers/menu_ujian_controller.dart';

class MenuUjianBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MenuUjianController>(
      () => MenuUjianController(),
    );
  }
}

import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/ruang_ujian_controller.dart';

class RuangUjianView extends GetView<RuangUjianController> {
  const RuangUjianView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RuangUjianView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'RuangUjianView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}

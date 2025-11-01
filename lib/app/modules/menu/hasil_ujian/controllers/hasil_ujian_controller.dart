import 'package:aplikasi_ujian/app/data/model/jadwal_ujian_model.dart';
import 'package:get/get.dart';

class HasilUjianController extends GetxController {
  var kelasList = <Map<String, dynamic>>[].obs;
  static final dataUjian = Rx<JadwalUjianModel?>(null);
  var countFilter = 0.obs;
  var isFilter = false.obs;
  @override
  void onInit() {
    super.onInit();
    // data dummy
    kelasList.assignAll([
      {
        'namaKelas': 'X RPL 1',
        'siswa': [
          {'nama': 'Andi', 'nilai': 85.2},
          {'nama': 'Budi', 'nilai': 90.6},
        ],
      },
      {
        'namaKelas': 'X RPL 2',
        'siswa': [
          {'nama': 'Citra', 'nilai': 88.2},
          {'nama': 'Dewi', 'nilai': 92.5},
        ],
      },
    ]);
  }

  void editKelas(int index) {
    print("Edit kelas ${kelasList[index]['namaKelas']}");
  }

  void hapusKelas(int index) {
    kelasList.removeAt(index);
  }

  void editSiswa(int kelasIndex, int siswaIndex, Map<String, dynamic> siswa) {
    // TODO: tampilkan dialog edit siswa
    print(
        "Edit ${siswa['nama']} di kelas ${kelasList[kelasIndex]['namaKelas']}");
  }

  void hapusSiswa(int kelasIndex, int siswaIndex) {
    kelasList[kelasIndex]['siswa'].removeAt(siswaIndex);
    kelasList.refresh();
  }
}

// To parse this JSON data, do
//
//     final listSiswaModel = listSiswaModelFromJson(jsonString);

import 'dart:convert';

ListSiswaModel listSiswaModelFromJson(String str) => ListSiswaModel.fromJson(json.decode(str));

String listSiswaModelToJson(ListSiswaModel data) => json.encode(data.toJson());

class ListSiswaModel {
    String? message;
    List<SiswaModel>? data;

    ListSiswaModel({
        this.message,
        this.data,
    });

    factory ListSiswaModel.fromJson(Map<String, dynamic> json) => ListSiswaModel(
        message: json["message"],
        data: json["data"] == null ? [] : List<SiswaModel>.from(json["data"]!.map((x) => SiswaModel.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class SiswaModel {
    int? id;
    String? namaJurusan;
    String? namaSiswa;
    int? nis;
    int? idTahun;
    String? namaKelas;
    int? idJurusan;

    SiswaModel({
        this.id,
        this.namaJurusan,
        this.namaSiswa,
        this.nis,
        this.idTahun,
        this.namaKelas,
        this.idJurusan,
    });

    factory SiswaModel.fromJson(Map<String, dynamic> json) => SiswaModel(
        id: json["id"],
        namaJurusan: json["nama_jurusan"],
        namaSiswa: json["nama_siswa"],
        nis: json["nis"],
        idTahun: json["id_tahun"],
        namaKelas: json["nama_kelas"],
        idJurusan: json["id_jurusan"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "nama_jurusan": namaJurusan,
        "nama_siswa": namaSiswa,
        "nis": nis,
        "id_tahun": idTahun,
        "nama_kelas": namaKelas,
        "id_jurusan": idJurusan,
    };
}

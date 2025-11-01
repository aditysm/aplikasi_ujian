// To parse this JSON data, do
//
//     final listKelasModel = listKelasModelFromJson(jsonString);

import 'dart:convert';

ListKelasModel listKelasModelFromJson(String str) => ListKelasModel.fromJson(json.decode(str));

String listKelasModelToJson(ListKelasModel data) => json.encode(data.toJson());

class ListKelasModel {
    String? message;
    List<KelasModel>? data;

    ListKelasModel({
        this.message,
        this.data,
    });

    factory ListKelasModel.fromJson(Map<String, dynamic> json) => ListKelasModel(
        message: json["message"],
        data: json["data"] == null ? [] : List<KelasModel>.from(json["data"]!.map((x) => KelasModel.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class KelasModel {
    int? id;
    String? namaJurusan;
    int? idTahun;
    String? namaKelas;
    int? idJurusan;

    KelasModel({
        this.id,
        this.namaJurusan,
        this.idTahun,
        this.namaKelas,
        this.idJurusan,
    });

    factory KelasModel.fromJson(Map<String, dynamic> json) => KelasModel(
        id: json["id"],
        namaJurusan: json["nama_jurusan"],
        idTahun: json["id_tahun"],
        namaKelas: json["nama_kelas"],
        idJurusan: json["id_jurusan"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "nama_jurusan": namaJurusan,
        "id_tahun": idTahun,
        "nama_kelas": namaKelas,
        "id_jurusan": idJurusan,
    };
}

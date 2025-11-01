// To parse this JSON data, do
//
//     final listJurusanModel = listJurusanModelFromJson(jsonString);

import 'dart:convert';

ListJurusanModel listJurusanModelFromJson(String str) => ListJurusanModel.fromJson(json.decode(str));

String listJurusanModelToJson(ListJurusanModel data) => json.encode(data.toJson());

class ListJurusanModel {
    String? message;
    List<JurusanModel>? data;

    ListJurusanModel({
        this.message,
        this.data,
    });

    factory ListJurusanModel.fromJson(Map<String, dynamic> json) => ListJurusanModel(
        message: json["message"],
        data: json["data"] == null ? [] : List<JurusanModel>.from(json["data"]!.map((x) => JurusanModel.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class JurusanModel {
    int? id;
    String? namaJurusan;
    int? idTahun;

    JurusanModel({
        this.id,
        this.namaJurusan,
        this.idTahun,
    });

    factory JurusanModel.fromJson(Map<String, dynamic> json) => JurusanModel(
        id: json["id"],
        namaJurusan: json["nama_jurusan"],
        idTahun: json["id_tahun"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "nama_jurusan": namaJurusan,
        "id_tahun": idTahun,
    };
}

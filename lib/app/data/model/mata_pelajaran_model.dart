// To parse this JSON data, do
//
//     final listMataPelajaranModel = listMataPelajaranModelFromJson(jsonString);

import 'dart:convert';

ListMataPelajaranModel listMataPelajaranModelFromJson(String str) => ListMataPelajaranModel.fromJson(json.decode(str));

String listMataPelajaranModelToJson(ListMataPelajaranModel data) => json.encode(data.toJson());

class ListMataPelajaranModel {
    String? message;
    List<MataPelajaranModel>? data;

    ListMataPelajaranModel({
        this.message,
        this.data,
    });

    factory ListMataPelajaranModel.fromJson(Map<String, dynamic> json) => ListMataPelajaranModel(
        message: json["message"],
        data: json["data"] == null ? [] : List<MataPelajaranModel>.from(json["data"]!.map((x) => MataPelajaranModel.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class MataPelajaranModel {
    int? id;
    String? namaMapel;
    bool? aktif;

    MataPelajaranModel({
        this.id,
        this.namaMapel,
        this.aktif,
    });

    factory MataPelajaranModel.fromJson(Map<String, dynamic> json) => MataPelajaranModel(
        id: json["id"],
        namaMapel: json["nama_mapel"],
        aktif: json["aktif"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "nama_mapel": namaMapel,
        "aktif": aktif,
    };
}

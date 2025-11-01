// To parse this JSON data, do
//
//     final listJadwalUjianModel = listJadwalUjianModelFromJson(jsonString);

import 'dart:convert';

ListJadwalUjianModel listJadwalUjianModelFromJson(String str) => ListJadwalUjianModel.fromJson(json.decode(str));

String listJadwalUjianModelToJson(ListJadwalUjianModel data) => json.encode(data.toJson());

class ListJadwalUjianModel {
    String? message;
    List<JadwalUjianModel>? data;

    ListJadwalUjianModel({
        this.message,
        this.data,
    });

    factory ListJadwalUjianModel.fromJson(Map<String, dynamic> json) => ListJadwalUjianModel(
        message: json["message"],
        data: json["data"] == null ? [] : List<JadwalUjianModel>.from(json["data"]!.map((x) => JadwalUjianModel.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class JadwalUjianModel {
    int? id;
    String? kelas;
    String? label;
    String? mapel;
    String? description;
    String? peserta;
    String? date;
    String? time;

    JadwalUjianModel({
        this.id,
        this.kelas,
        this.label,
        this.mapel,
        this.description,
        this.peserta,
        this.date,
        this.time,
    });

    factory JadwalUjianModel.fromJson(Map<String, dynamic> json) => JadwalUjianModel(
        id: json["id"],
        kelas: json["kelas"],
        label: json["label"],
        mapel: json["mapel"],
        description: json["description"],
        peserta: json["peserta"],
        date: json["date"],
        time: json["time"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "kelas": kelas,
        "label": label,
        "description": description,
        "peserta": peserta,
        "date": date,
        "time": time,
    };
}

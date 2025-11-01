// To parse this JSON data, do
//
//     final listOperatorModel = listOperatorModelFromJson(jsonString);

import 'dart:convert';

ListOperatorModel listOperatorModelFromJson(String str) =>
    ListOperatorModel.fromJson(json.decode(str));

String listOperatorModelToJson(ListOperatorModel data) =>
    json.encode(data.toJson());

class ListOperatorModel {
  String? message;
  List<OperatorModel>? data;

  ListOperatorModel({
    this.message,
    this.data,
  });

  factory ListOperatorModel.fromJson(Map<String, dynamic> json) =>
      ListOperatorModel(
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<OperatorModel>.from(json["data"]!.map((x) => OperatorModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class OperatorModel {
  int? id;
  String? username;
  String? nama;

  OperatorModel({
    this.id,
    this.username,
    this.nama,
  });

  factory OperatorModel.fromJson(Map<String, dynamic> json) => OperatorModel(
        id: json["id"],
        username: json["username"],
        nama: json["nama"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "username": username,
        "nama": nama,
      };
}

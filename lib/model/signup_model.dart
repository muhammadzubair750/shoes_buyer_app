
import 'dart:convert';

class SignupModel {
  String? message;
  String? token;
  DateTime? expiresAt;
  User? user;

  SignupModel({
    this.message,
    this.token,
    this.expiresAt,
    this.user,
  });

  factory SignupModel.fromRawJson(String str) => SignupModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SignupModel.fromJson(Map<String, dynamic> json) => SignupModel(
    message: json["message"],
    token: json["token"],
    expiresAt: json["expiresAt"] == null ? null : DateTime.parse(json["expiresAt"]),
    user: json["user"] == null ? null : User.fromJson(json["user"]),
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "token": token,
    "expiresAt": expiresAt?.toIso8601String(),
    "user": user?.toJson(),
  };
}

class User {
  String? id;
  String? name;
  String? email;
  DateTime? createdAt;

  User({
    this.id,
    this.name,
    this.email,
    this.createdAt,
  });

  factory User.fromRawJson(String str) => User.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    name: json["name"],
    email: json["email"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "createdAt": createdAt?.toIso8601String(),
  };
}

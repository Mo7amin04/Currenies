  import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
    String? name;
    String? code;
    bool? is24Format;
    DateTime? lastUpdate;
    String? logo;
    String? color;
    double? fontSize;

    UserModel({
      this.name,
      this.logo,
      this.code,
      this.is24Format,
      this.lastUpdate,
      this.color,
      this.fontSize,
    });

    UserModel.fromJson(Map<String, dynamic> json) {
      lastUpdate= (json['lastUpdate'] as Timestamp).toDate();
      is24Format = json["is24Format"];
      name = json["name"];
     color = json["color"];
      fontSize = json["fontSize"];
      logo = json["logo"];
      code = json["code"];
    }

    Map<String, dynamic> toMap() {
      return {
        "code": code,
        "color": color,
        "fontSize": fontSize,
        'lastUpdate': lastUpdate,
        "is24Format": is24Format,
        "name": name,
        "logo": logo,
      };
    }
  }

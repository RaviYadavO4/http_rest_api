import 'package:http_rest_api/model/user_dob.dart';
import 'package:http_rest_api/model/user_location.dart';
import 'package:http_rest_api/model/user_name.dart';
import 'package:http_rest_api/model/user_picture.dart';

class User {
  final String gender;
  final String email;
  final String phone;
  final String cell;
  final String nat;
  final UserName name;
  final UserDob dob;
  final UserLocation location;
  final UserPicture picture;

  User({
    required this.gender,
    required this.email,
    required this.phone,
    required this.cell,
    required this.nat,
    required this.name,
    required this.dob,
    required this.location,
    required this.picture,
  });

  factory User.fromMap(Map<String, dynamic> json){
    final name = UserName.fromJson(json['name']);
    final dob = UserDob.fromJson(json['dob']);
    final location = UserLocation.fromJson(json['location']);
    final picture = UserPicture.fromJson(json['picture']);

    



    final user = User(gender: json['gender'], email: json['email'], phone: json['phone'], cell: json['cell'], nat: json['nat'], name: name, dob: dob, location: location, picture: picture);

    return user;
  }

  String get fullName {
    return '${name.title} ${name.first} ${name.last}';
  }
}
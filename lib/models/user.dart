import 'package:almater_store/models/address.dart';

class User {
  final int id;
  final String firstName;
  final String lastName;
  final String username;
  final String email;
  final String phone;
  final Address? address;
  final String image;

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.email,
    required this.phone,
    this.address,
    required this.image,
  });

  /// Named constructor — NOT a factory
  User.fromJson(Map<String, dynamic> json)
      : id = json["id"],
        firstName = json["firstName"] ?? "",
        lastName = json["lastName"] ?? "",
        username = json["username"] ?? "",
        email = json["email"] ?? "",
        phone = json["phone"] ?? "",
        image = json["image"] ?? "",
        address = json["address"] != null
            ? Address.fromJson(json["address"])
            : null;

  Map<String, dynamic> toJson() => {
        "id": id,
        "firstName": firstName,
        "lastName": lastName,
        "username": username,
        "email": email,
        "phone": phone,
        "image": image,
        if (address != null) "address": address!.toJson(),
      };
}

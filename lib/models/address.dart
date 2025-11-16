
import 'package:almater_store/models/coordinate.dart';

/// =============================
/// ADDRESS
/// =============================
class Address {
  final String address;
  final String city;
  final String postalCode;
  final Coordinates? coordinates;

  Address({
    required this.address,
    required this.city,
    required this.postalCode,
    this.coordinates,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
        address: json["address"] ?? "",
        city: json["city"] ?? "",
        postalCode: json["postalCode"]?.toString() ?? "",
        coordinates: json["coordinates"] != null
            ? Coordinates.fromJson(json["coordinates"])
            : null,
      );

  Map<String, dynamic> toJson() => {
        "address": address,
        "city": city,
        "postalCode": postalCode,
        if (coordinates != null) "coordinates": coordinates!.toJson(),
      };
}

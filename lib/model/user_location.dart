import 'package:http_rest_api/model/location_coordinates.dart';
import 'package:http_rest_api/model/location_street.dart';
import 'package:http_rest_api/model/location_timezone.dart';

class UserLocation {
  LocationStreet street;
    String city;
    String state;
    String country;
    dynamic postcode;
    LocationCoordinates coordinates;
    LocationTimezone timezone;

    UserLocation({
        required this.street,
        required this.city,
        required this.state,
        required this.country,
        required this.postcode,
        required this.coordinates,
        required this.timezone,
    });

    factory UserLocation.fromJson(Map<String, dynamic> json) {
      final street = LocationStreet.fromJson(json['street']);
      final coordinates = LocationCoordinates.fromJson(json['coordinates']);
      final timezone = LocationTimezone.fromJson(json['timezone']);
      return UserLocation(street: street, city: json['city'], state: json['state'], country: json['country'], postcode: json['postcode'], coordinates: coordinates, timezone: timezone);
    }

}
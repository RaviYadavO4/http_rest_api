class LocationCoordinates {
  String latitude;
    String longitude;

    LocationCoordinates({
        required this.latitude,
        required this.longitude,
    });

    factory LocationCoordinates.fromJson(Map<String, dynamic> json) {
      return LocationCoordinates(latitude: json['latitude'], longitude: json['longitude']);
    }
}
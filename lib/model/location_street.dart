class LocationStreet {
    dynamic number;
    String name;

    LocationStreet({
        required this.number,
        required this.name,
    });

    factory LocationStreet.fromJson(Map<String, dynamic> json) {
      return LocationStreet(number: json['number'], name: json['name']);
    }
}
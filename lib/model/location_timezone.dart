class LocationTimezone {
  String offset;
    String description;

    LocationTimezone({
        required this.offset,
        required this.description,
    });

    factory LocationTimezone.fromJson(Map<String, dynamic> json) {
      return LocationTimezone(offset: json['offset'], description: json['description']);
    }
  
}
class Location {
  final double? longitude;
  final double? latitude;
  final String address;
  final String phoneNumber;

  Location({
    required this.address,
    required this.phoneNumber,
    this.latitude,
    this.longitude,
  });
}

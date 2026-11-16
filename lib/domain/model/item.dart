class Item {
  final String trackingNo;
  final Location destination;
  final Location pickup;
  final OrderStatus orderStatus;

  const Item({
    required this.trackingNo,
    required this.destination,
    required this.pickup,
    required this.orderStatus,
  });
}

class Location {
  final double? longitude;
  final double? latitude;
  final String address;

  const Location({this.latitude, this.longitude, required this.address});

  Map<String, dynamic> toJson() => {
    'address': address,
    if (latitude != null) 'latitude': latitude,
    if (longitude != null) 'longitude': longitude,
  };
}

enum OrderStatus { pending, processing, pickup, delivering, deliveried }

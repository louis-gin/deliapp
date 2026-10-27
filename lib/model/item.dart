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
  final String longitude;
  final String lattitude;
  final String address;

  const Location({
    required this.lattitude,
    required this.longitude,
    required this.address,
  });
}

enum OrderStatus { pending, processing, pickup, delivering, deliveried }

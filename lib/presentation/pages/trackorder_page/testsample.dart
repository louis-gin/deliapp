import 'package:flutter/material.dart';

const _orange = Color(0xFFE87524);
const _background = Color(0xFFFFFAF4);
const _cardColor = Color(0xFFFFFDF9);
const _muted = Color(0xFF858585);

// ------------------------------------------
// 1. DATA MODELS
// ------------------------------------------

class TrackingEvent {
  final String title;
  final String date;

  const TrackingEvent({required this.title, required this.date});
}

class Shipment {
  final String trackingNumber;
  final String status;
  final String expectedDelivery;
  final String weight;
  final String dimensions;
  final String sender;
  final String destination;
  final List<TrackingEvent> events;

  const Shipment({
    required this.trackingNumber,
    required this.status,
    required this.expectedDelivery,
    required this.weight,
    required this.dimensions,
    required this.sender,
    required this.destination,
    required this.events,
  });
}

const sampleShipment = Shipment(
  trackingNumber: 'SG123456789',
  status: 'Delivered',
  expectedDelivery: 'Apr 25, 2:30 PM – 4:30 PM',
  weight: '1.2 kg',
  dimensions: '25 × 20 × 15 cm',
  sender: 'Amazon Store',
  destination: '123 Madison Ave\nNew York, NY 10016',
  events: [
    TrackingEvent(title: 'Order Placed', date: 'Apr 25, 09:15 AM'),
    TrackingEvent(title: 'Picked Up', date: 'Apr 25, 11:20 AM'),
    TrackingEvent(title: 'In Transit', date: 'Apr 25, 01:45 PM'),
    TrackingEvent(title: 'Out for Delivery', date: 'Apr 25, 02:10 PM'),
    TrackingEvent(title: 'Delivered', date: 'Apr 25, 03:05 PM'),
  ],
);

// ------------------------------------------
// 2. APP
// ------------------------------------------

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ShipmentTrackingScreen(shipment: sampleShipment),
    ),
  );
}

class ShipmentTrackingScreen extends StatelessWidget {
  final Shipment shipment;

  const ShipmentTrackingScreen({super.key, required this.shipment});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,

      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  ShipmentHeader(shipment: shipment),
                  const SizedBox(height: 12),
                  TrackingTimeline(events: shipment.events),
                  const SizedBox(height: 12),
                  PackageInformationCard(shipment: shipment),
                ],
              ),
            ),
          ),
        ),
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Center(
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton(
                  onPressed: () {
                    // Replace with support navigation.
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Opening support...')),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: _orange,
                    side: const BorderSide(color: _orange, width: 1.5),
                    shape: const StadiumBorder(),
                  ),
                  child: const Text(
                    'Need Help?',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------
// 3. REUSABLE CARD
// ------------------------------------------

class _TrackingCard extends StatelessWidget {
  final Widget child;

  const _TrackingCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 12,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }
}

// ------------------------------------------
// 4. SHIPMENT HEADER
// ------------------------------------------

class ShipmentHeader extends StatelessWidget {
  final Shipment shipment;

  const ShipmentHeader({super.key, required this.shipment});

  @override
  Widget build(BuildContext context) {
    return _TrackingCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '#${shipment.trackingNumber}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF7DBD84),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  shipment.status,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Expected delivery',
            style: TextStyle(fontSize: 12, color: _muted),
          ),
          const SizedBox(height: 4),
          Text(
            shipment.expectedDelivery,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

// ------------------------------------------
// 5. TRACKING TIMELINE
// ------------------------------------------

class TrackingTimeline extends StatelessWidget {
  final List<TrackingEvent> events;

  const TrackingTimeline({super.key, required this.events});

  @override
  Widget build(BuildContext context) {
    return _TrackingCard(
      child: Column(
        children: List.generate(
          events.length,
          (index) => _TrackingStepTile(
            event: events[index],
            isFirst: index == 0,
            isLast: index == events.length - 1,
          ),
        ),
      ),
    );
  }
}

class _TrackingStepTile extends StatelessWidget {
  final TrackingEvent event;
  final bool isFirst;
  final bool isLast;

  const _TrackingStepTile({
    required this.event,
    required this.isFirst,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline indicator and connecting line
          SizedBox(
            width: 36,
            height: 64,
            child: Stack(
              children: [
                if (!isFirst)
                  const Positioned(
                    left: 13,
                    top: 0,
                    height: 11,
                    width: 2,
                    child: ColoredBox(color: _orange),
                  ),

                if (!isLast)
                  const Positioned(
                    left: 13,
                    top: 11,
                    bottom: 0,
                    width: 2,
                    child: ColoredBox(color: _orange),
                  ),

                Positioned(
                  left: 2,
                  top: 0,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: const BoxDecoration(
                      color: _orange,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check,
                      size: 15,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // Timeline content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  event.date,
                  style: const TextStyle(fontSize: 11, color: _muted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------------------------------
// 6. PACKAGE INFORMATION
// ------------------------------------------

class PackageInformationCard extends StatelessWidget {
  final Shipment shipment;

  const PackageInformationCard({super.key, required this.shipment});

  @override
  Widget build(BuildContext context) {
    return _TrackingCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFFF8E5CF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text('📦', style: TextStyle(fontSize: 27)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Package Information',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${shipment.weight} · '
                      '${shipment.dimensions}',
                      style: const TextStyle(fontSize: 11, color: _muted),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          const Text('From', style: TextStyle(color: _muted, fontSize: 12)),
          const SizedBox(height: 5),
          Text(shipment.sender, style: const TextStyle(fontSize: 13)),

          const SizedBox(height: 18),

          const Text('To', style: TextStyle(color: _muted, fontSize: 12)),
          const SizedBox(height: 5),
          Text(
            shipment.destination,
            style: const TextStyle(fontSize: 13, height: 1.5),
          ),
        ],
      ),
    );
  }
}

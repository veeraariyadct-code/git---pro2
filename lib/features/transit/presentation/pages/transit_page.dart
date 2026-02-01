import 'package:flutter/material.dart';

class TransitPage extends StatelessWidget {
  const TransitPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Public Transit')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Nearby Transit Options', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              _TransitCard(
                type: 'Bus',
                route: 'Route B45',
                departure: '2:30 PM',
                arrival: '3:15 PM',
                co2: '0.1 kg',
              ),
              _TransitCard(
                type: 'Metro',
                route: 'Red Line',
                departure: '2:35 PM',
                arrival: '2:55 PM',
                co2: '0.05 kg',
              ),
              _TransitCard(
                type: 'Tram',
                route: 'Line 12',
                departure: '2:45 PM',
                arrival: '3:10 PM',
                co2: '0.08 kg',
              ),
              const SizedBox(height: 24),
              const Text('Transit Benefits', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ListTile(
                leading: const Icon(Icons.eco, color: Color(0xFF22C55E)),
                title: const Text('Eco-Friendly'),
                subtitle: const Text('Reduce carbon emissions'),
              ),
              ListTile(
                leading: const Icon(Icons.monetization_on, color: Color(0xFF0EA5E9)),
                title: const Text('Cost Effective'),
                subtitle: const Text('Save money on fuel'),
              ),
              ListTile(
                leading: const Icon(Icons.accessibility, color: Color(0xFFF97316)),
                title: const Text('Accessible'),
                subtitle: const Text('Easy to use and convenient'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TransitCard extends StatelessWidget {
  final String type;
  final String route;
  final String departure;
  final String arrival;
  final String co2;

  const _TransitCard({
    required this.type,
    required this.route,
    required this.departure,
    required this.arrival,
    required this.co2,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(type, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF22C55E).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text('Eco', style: TextStyle(color: Color(0xFF22C55E), fontSize: 12)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(route, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Departs', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    Text(departure, style: const TextStyle(fontWeight: FontWeight.w600)),
                  ],
                ),
                const Icon(Icons.arrow_forward),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Arrives', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    Text(arrival, style: const TextStyle(fontWeight: FontWeight.w600)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('CO2: $co2 per person', style: const TextStyle(color: Color(0xFF22C55E), fontSize: 12, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}

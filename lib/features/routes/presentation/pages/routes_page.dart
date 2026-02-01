import 'package:flutter/material.dart';

class RoutesPage extends StatefulWidget {
  const RoutesPage({Key? key}) : super(key: key);

  @override
  State<RoutesPage> createState() => _RoutesPageState();
}

class _RoutesPageState extends State<RoutesPage> {
  final destinationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Find Route')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: destinationController,
                decoration: InputDecoration(
                  labelText: 'Enter destination',
                  prefixIcon: const Icon(Icons.location_on),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text('Search Route'),
                ),
              ),
              const SizedBox(height: 24),
              const Text('Suggested Routes', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              _RouteCard(
                route: 'Route 1 - Fastest',
                distance: '8.5 km',
                duration: '22 mins',
                co2: '2.3 kg CO2',
              ),
              _RouteCard(
                route: 'Route 2 - Eco-friendly',
                distance: '8.8 km',
                duration: '25 mins',
                co2: '1.1 kg CO2',
              ),
              _RouteCard(
                route: 'Route 3 - Scenic',
                distance: '9.2 km',
                duration: '28 mins',
                co2: '2.5 kg CO2',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RouteCard extends StatelessWidget {
  final String route;
  final String distance;
  final String duration;
  final String co2;

  const _RouteCard({
    required this.route,
    required this.distance,
    required this.duration,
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
            Text(route, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(distance, style: const TextStyle(color: Colors.grey)),
                Text(duration, style: const TextStyle(color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 8),
            Text(co2, style: const TextStyle(color: Color(0xFF22C55E), fontSize: 12, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('Select Route'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

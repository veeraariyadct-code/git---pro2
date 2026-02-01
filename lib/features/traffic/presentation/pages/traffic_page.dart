import 'package:flutter/material.dart';

class TrafficPage extends StatelessWidget {
  const TrafficPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Live Traffic')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text('Congestion Level', style: TextStyle(color: Colors.grey, fontSize: 12)),
                              Text('45%', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28, color: Colors.orange)),
                            ],
                          ),
                          const Icon(Icons.traffic, size: 48, color: Color(0xFF0EA5E9)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      LinearProgressIndicator(
                        value: 0.45,
                        minHeight: 8,
                        backgroundColor: Colors.grey[200],
                        valueColor: AlwaysStoppedAnimation(Colors.orange[400]),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text('Road Conditions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              _TrafficItem(road: 'Main Street', status: 'Heavy Traffic', color: Colors.red),
              _TrafficItem(road: 'Highway 101', status: 'Moderate Traffic', color: Colors.orange),
              _TrafficItem(road: 'Park Avenue', status: 'Light Traffic', color: Colors.green),
              _TrafficItem(road: 'Downtown Loop', status: 'Clear', color: Colors.green),
            ],
          ),
        ),
      ),
    );
  }
}

class _TrafficItem extends StatelessWidget {
  final String road;
  final String status;
  final Color color;

  const _TrafficItem({required this.road, required this.status, required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        title: Text(road, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(status),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}

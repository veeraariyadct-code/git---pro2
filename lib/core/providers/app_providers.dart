import 'package:flutter_riverpod/flutter_riverpod.dart';

final trafficDataProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  return {
    'congestion': 45,
    'averageSpeed': 35,
    'incidents': 3,
    'timestamp': DateTime.now(),
  };
});

final routeProvider = FutureProvider.family<Map<String, dynamic>, String>((ref, destination) async {
  return {
    'distance': '8.5 km',
    'duration': '22 mins',
    'alternatives': 3,
    'co2Saved': '2.3 kg',
  };
});

final parkingProvider = FutureProvider<List<Map<String, dynamic>>>((ref) async {
  return [
    {'name': 'Downtown Parking', 'available': 45, 'total': 120, 'price': '\$2/hour'},
    {'name': 'Central Station Lot', 'available': 12, 'total': 200, 'price': '\$1.5/hour'},
    {'name': 'Mall Parking', 'available': 78, 'total': 300, 'price': '\$3/hour'},
  ];
});

final transitProvider = FutureProvider<List<Map<String, dynamic>>>((ref) async {
  return [
    {
      'type': 'Bus',
      'route': 'B45',
      'departure': '2:30 PM',
      'arrival': '3:15 PM',
      'cost': '\$2.50',
      'co2': '0.1 kg per person',
    },
    {
      'type': 'Metro',
      'route': 'Red Line',
      'departure': '2:35 PM',
      'arrival': '2:55 PM',
      'cost': '\$2.00',
      'co2': '0.05 kg per person',
    },
  ];
});

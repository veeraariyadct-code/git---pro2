# 🚗 UrbanFlow - Smart City Mobility

[![Flutter](https://img.shields.io/badge/Flutter-3.0%2B-blue)](https://flutter.dev)
[![Firebase](https://img.shields.io/badge/Firebase-Latest-orange)](https://firebase.google.com)
[![Dart](https://img.shields.io/badge/Dart-3.0%2B-0175C2)](https://dart.dev)

## 📱 Overview

**UrbanFlow** is an intelligent urban mobility platform that optimizes commuting by providing real-time traffic data, intelligent route suggestions, parking availability, and sustainable transportation options to reduce urban congestion and emissions.

### Core Mission
Transform urban mobility through intelligent, sustainable commuting solutions.

---

## 🎯 Key Features

### 1. **Real-Time Traffic Monitoring** 🚦
- Live traffic congestion levels
- Road condition updates (clear, moderate, heavy)
- Incident reporting (accidents, construction)
- Traffic analytics by location
- Peak hour predictions
- Average speed tracking

### 2. **Intelligent Route Optimization** 🗺️
- Multiple route suggestions
- Travel time estimates
- Distance comparison
- CO2 emission calculation per route
- Real-time rerouting
- Historic route performance

### 3. **Parking Management** 🅿️
- Available parking spaces
- Parking pricing
- Booking system
- Reserved spot maps
- Parking history
- Payment integration

### 4. **Sustainable Transit Options** 🚌
- Bus route information
- Metro/subway options
- Tram schedules
- CO2 emission comparison
- Transit schedule optimization
- Integrated ticketing

### 5. **Smart Commute Analytics** 📊
- CO2 savings tracker
- Monthly commute statistics
- Money saved calculation
- Transportation mode comparison
- Environmental impact visualization
- Badges for sustainable choices

---

## 🏗️ Project Architecture

### Feature-Based Structure
```
lib/
├── main.dart                          # App entry point
├── firebase_options.dart              # Firebase config
├── config/
│   ├── routes/
│   │   └── app_router.dart           # 9 routes
│   └── theme/
│       └── app_theme.dart            # Material 3 (Blue)
├── core/
│   ├── models/
│   │   ├── traffic_model.dart
│   │   ├── route_model.dart
│   │   ├── parking_model.dart
│   │   └── transit_model.dart
│   ├── services/
│   │   ├── auth_service.dart
│   │   ├── firestore_service.dart
│   │   ├── maps_service.dart         # Google Maps
│   │   └── traffic_service.dart
│   └── providers/
│       └── app_providers.dart        # 4+ providers
└── features/
    ├── splash/
    │   └── presentation/pages/splash_page.dart
    ├── auth/
    │   └── presentation/pages/
    │       ├── login_page.dart
    │       └── signup_page.dart
    ├── home/
    │   └── presentation/pages/home_page.dart
    ├── traffic/
    │   └── presentation/pages/traffic_page.dart
    ├── routes/
    │   └── presentation/pages/routes_page.dart
    ├── parking/
    │   └── presentation/pages/parking_page.dart
    ├── transit/
    │   └── presentation/pages/transit_page.dart
    └── profile/
        └── presentation/pages/profile_page.dart
```

---

## 🎨 Design System

### Color Palette
- **Primary:** Blue (#0EA5E9)
- **Secondary:** Light Blue (#38BDF8)
- **Accent:** Dark Blue (#0284C7)
- **Success:** Green (#22C55E)
- **Warning:** Orange (#F97316)
- **Error:** Red (#EF4444)

### Typography
- **Font Family:** Poppins
- **Headlines:** Poppins Bold
- **Body:** Poppins Regular

---

## 🚀 Getting Started

### Prerequisites
```bash
flutter --version  # 3.0+
dart --version    # 3.0+
```

### Installation

#### 1. Navigate to Project
```bash
cd UrbanFlow_Flutter
```

#### 2. Install Dependencies
```bash
flutter pub get
```

#### 3. Configure Firebase
- Create Firebase project "UrbanFlow"
- Download config files
- Update `lib/firebase_options.dart`
- Enable services

#### 4. Configure Google Maps
- Get API key from [Google Cloud Console](https://console.cloud.google.com)
- Enable Maps SDK for Android
- Enable Maps SDK for iOS
- Enable Maps SDK for Web
- Update AndroidManifest.xml & Info.plist

#### 5. Run Application
```bash
flutter run -d chrome
flutter run
flutter run -d ios
```

---

## 🔐 Firebase & APIs Setup

### Firestore Collections
```
users/
├── {userId}
│   ├── email: string
│   ├── name: string
│   ├── avatar: string
│   ├── homeLocation: geopoint
│   ├── workLocation: geopoint
│   ├── preferredTransport: string
│   ├── co2Saved: number (kg)
│   ├── tripsCount: number
│   └── createdAt: timestamp

trips/
├── {tripId}
│   ├── userId: string
│   ├── startLocation: geopoint
│   ├── endLocation: geopoint
│   ├── transportMode: string (car, bus, metro, walk, bike)
│   ├── distance: number (km)
│   ├── duration: number (minutes)
│   ├── co2Emitted: number (kg)
│   ├── costSaved: number
│   ├── date: timestamp
│   └── rating: number

parkedCars/
├── {parkingId}
│   ├── location: geopoint
│   ├── name: string
│   ├── totalSpots: number
│   ├── availableSpots: number
│   ├── hourlyRate: number
│   ├── pricePerDay: number
│   ├── amenities: array
│   └── openingHours: string
```

### Google Maps Integration
```dart
// Initialize Google Maps
GoogleMapsApi.initialize(
  androidApiKey: 'YOUR_ANDROID_API_KEY',
  iosApiKey: 'YOUR_IOS_API_KEY',
);

// Get directions
final directions = await GoogleMapsService.getDirections(
  origin: LatLng(lat1, lng1),
  destination: LatLng(lat2, lng2),
  mode: 'driving', // or transit, walking, bicycling
);
```

### Traffic Data API
```dart
// Real-time traffic conditions
final traffic = await TrafficService.getTrafficData(
  location: LatLng(lat, lng),
  radius: 5000, // 5km
);

// Returns
{
  'congestion': 0.45, // 0-1 (45% congestion)
  'avgSpeed': 35, // km/h
  'incidents': [
    {
      'type': 'accident',
      'location': {'lat': lat, 'lng': lng},
      'severity': 'high'
    }
  ]
}
```

---

## 📊 Data Models

### Route Model
```dart
class Route {
  final String id;
  final LatLng origin;
  final LatLng destination;
  final double distance;
  final int duration;
  final double co2Emissions;
  final double cost;
  final String mode; // driving, transit, walking, cycling
  final List<RouteLeg> legs;
  final List<LatLng> polyline;
}
```

### Parking Model
```dart
class ParkingSpot {
  final String id;
  final String name;
  final LatLng location;
  final int totalSpots;
  final int availableSpots;
  final double hourlyRate;
  final double dailyRate;
  final List<String> amenities;
  final String openingHours;
}
```

### Transit Model
```dart
class TransitOption {
  final String id;
  final String type; // bus, metro, tram
  final String lineNumber;
  final DateTime departureTime;
  final DateTime arrivalTime;
  final int stops;
  final double co2PerPerson;
  final String startStation;
  final String endStation;
}
```

---

## 🎮 State Management

### Riverpod Providers
```dart
// Traffic data
final trafficDataProvider = FutureProvider<TrafficData>((ref) async {
  return ref.watch(trafficServiceProvider).getTrafficData();
});

// Route suggestions
final routesProvider = FutureProvider.family<List<Route>, RouteParams>(
  (ref, params) async {
    return ref.watch(mapsServiceProvider).getRoutes(
      origin: params.origin,
      destination: params.destination,
    );
  },
);

// Parking availability
final parkingProvider = FutureProvider<List<ParkingSpot>>((ref) async {
  return ref.watch(firestoreServiceProvider).getParkingSpots();
});

// Transit options
final transitProvider = FutureProvider.family<List<TransitOption>, RouteParams>(
  (ref, params) async {
    return ref.watch(firestoreServiceProvider).getTransitOptions(
      origin: params.origin,
      destination: params.destination,
    );
  },
);

// User trips history
final userTripsProvider = StreamProvider<List<Trip>>((ref) async* {
  final user = await ref.watch(userProvider.future);
  yield* ref.watch(firestoreServiceProvider).getUserTripsStream(user!.id);
});
```

---

## 🧭 Navigation Routes

```dart
GoRouter(
  routes: [
    GoRoute(path: '/', builder: (_, __) => SplashPage()),
    GoRoute(path: '/login', builder: (_, __) => LoginPage()),
    GoRoute(path: '/signup', builder: (_, __) => SignupPage()),
    GoRoute(path: '/home', builder: (_, __) => HomePage()),
    GoRoute(path: '/traffic', builder: (_, __) => TrafficPage()),
    GoRoute(path: '/routes', builder: (_, __) => RoutesPage()),
    GoRoute(path: '/parking', builder: (_, __) => ParkingPage()),
    GoRoute(path: '/transit', builder: (_, __) => TransitPage()),
    GoRoute(path: '/profile', builder: (_, __) => ProfilePage()),
  ],
);
```

---

## 📱 Screens Overview

### 1. **Splash Screen** 🎬
- App logo with animation
- Firebase & location initialization
- Permission requests

### 2. **Login Screen** 🔐
- Email input
- Password input
- Login button
- Sign up link

### 3. **Sign Up Screen** 📝
- Name input
- Email input
- Password input
- Confirm password
- Location picker (home)
- Work location (optional)
- Sign in link

### 4. **Home Screen** 🏠
- Top stat cards:
  - Current congestion level (%)
  - CO2 saved this month (kg)
  - Trips completed
- Quick action buttons:
  - Find Route
  - Check Traffic
  - Book Parking
  - Transit Options
- Favorite commute shortcut
- Recent trips section

### 5. **Traffic Monitoring** 🚦
- Live traffic map showing:
  - Congestion heat map
  - Incident markers
  - Average speed by road
- Traffic statistics:
  - Overall city congestion (%)
  - Average speed (km/h)
  - Number of incidents
- Traffic by area list:
  - Area name
  - Congestion level (color-coded)
  - Average speed
- Incidents log
- Traffic trends chart

### 6. **Route Optimization** 🗺️
- Route search form:
  - Origin input
  - Destination input
  - Departure time
  - Transport mode filter
- Route suggestions showing:
  - Distance (km)
  - Duration (minutes)
  - CO2 emissions (kg)
  - Cost estimate
  - Mode icon (car, bus, metro)
  - "View on Map" button
  - "Start Route" button
- Map view with:
  - Route polyline
  - Step-by-step directions
  - Real-time navigation
- CO2 savings comparison
- Alternative routes ranked by emissions

### 7. **Parking Management** 🅿️
- Nearby parking list:
  - Parking name & location
  - Available spots (x/total)
  - Hourly/daily rate
  - Amenities (wifi, EV charging, etc)
  - "Reserve Spot" button
  - Map view button
- Parking map showing:
  - Available parking locations
  - Availability percentage color
- Booking history:
  - Active reservations
  - Past bookings
  - Cancellation option
  - Duration & cost details

### 8. **Sustainable Transit** 🚌
- Public transport options:
  - Bus routes
  - Metro/subway lines
  - Tram lines
- Transit search form:
  - Origin station
  - Destination station
  - Departure time
- Transit options sorted by:
  - Duration
  - CO2 per person
  - Cost
- Each option shows:
  - Transport type icon
  - Line number
  - Departure/arrival times
  - Number of stops
  - CO2 emissions badge
  - "Get Directions" button
- Integrated payment options

### 9. **Profile Screen** 👤
- User name & avatar
- Email & phone
- Stats dashboard:
  - Total CO2 saved (kg)
  - Total trips
  - Total money saved
  - Average trip duration
  - Most used transport
- Preferred routes (starred)
- Transportation habits pie chart
- Settings button
- Logout button

---

## 📊 Key Metrics

### CO2 Calculations
```dart
// Car: ~192g CO2/km
// Bus: ~89g CO2/km (per person)
// Metro: ~41g CO2/km (per person)
// Bike/Walk: 0g CO2/km

double calculateCO2(double distance, String transportMode) {
  final emissions = {
    'car': 0.192,
    'bus': 0.089,
    'metro': 0.041,
    'walk': 0.0,
    'bike': 0.0,
  };
  return distance * (emissions[transportMode] ?? 0);
}
```

---

## 🧪 Testing

```bash
flutter test
flutter test --coverage
```

---

## 🚀 Deployment

### Android
```bash
flutter build apk --release
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
firebase deploy
```

---

## 📊 Metrics Summary

| Metric | Value |
|--------|-------|
| Total Screens | 8 |
| Routes | 9 |
| Data Collections | 3 |
| Providers | 4 |
| Lines of Code | 3000+ |

---

**Making cities smarter, cleaner, and more connected! 🌍**

**Last Updated:** February 2026  
**Version:** 1.0.0  
**Status:** Production Ready ✅

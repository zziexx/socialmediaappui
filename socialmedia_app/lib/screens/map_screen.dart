import 'package:flutter/material.dart';
import '../widgets/map_pin.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(color: Colors.teal[50]), // Placeholder for Google Maps
        const MapPin(top: 150, left: 100, emoji: "🛠️", label: "Drill"),
        const MapPin(top: 300, left: 220, emoji: "🌿", label: "Seeds"),
        Positioned(
          top: 60,
          left: 20,
          right: 20,
          child: SearchBar(
            hintText: "Search neighbors...",
            leading: const Icon(Icons.search),
          ),
        ),
      ],
    );
  }
}
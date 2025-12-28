import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exercices Flutter Map',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const ExerciseSelector(),
    );
  }
}

/// Menu principal pour sélectionner les exercices
class ExerciseSelector extends StatelessWidget {
  const ExerciseSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercices Flutter Map'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildExerciseCard(
            context,
            'Exercice 1',
            'Carte Simple',
            'Afficher une carte OSM centrée sur Casablanca',
            Icons.map,
            Colors.blue,
            const Exercise1Screen(),
          ),
          _buildExerciseCard(
            context,
            'Exercice 2',
            'Marqueur Simple',
            'Ajouter un marqueur rouge sur la carte',
            Icons.location_on,
            Colors.red,
            const Exercise2Screen(),
          ),
          _buildExerciseCard(
            context,
            'Exercice 3',
            'Plusieurs Marqueurs',
            'Afficher 3 villes du Maroc',
            Icons.place,
            Colors.green,
            const Exercise3Screen(),
          ),
          _buildExerciseCard(
            context,
            'Exercice 4',
            'Marqueurs Interactifs',
            'Cliquer sur les marqueurs pour afficher un message',
            Icons.touch_app,
            Colors.orange,
            const Exercise4Screen(),
          ),
          _buildExerciseCard(
            context,
            'Exercice 5',
            'Marqueur Personnalisé',
            'Créer un marqueur custom avec Container',
            Icons.mosque,
            Colors.purple,
            const Exercise5Screen(),
          ),
        ],
      ),
    );
  }

  Widget _buildExerciseCard(
    BuildContext context,
    String exerciseNumber,
    String title,
    String description,
    IconData icon,
    Color color,
    Widget screen,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text('$exerciseNumber: $title'),
        subtitle: Text(description),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => screen),
          );
        },
      ),
    );
  }
}

// ============================================================================
// EXERCICE 1 : Afficher une Carte Simple
// ============================================================================
class Exercise1Screen extends StatelessWidget {
  const Exercise1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercice 1: Carte Simple'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: FlutterMap(
        options: const MapOptions(
          initialCenter: LatLng(33.5731, -7.5898), // Casablanca
          initialZoom: 13.0,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.exercice_map_simple',
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// EXERCICE 2 : Ajouter un Marqueur
// ============================================================================
class Exercise2Screen extends StatelessWidget {
  const Exercise2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercice 2: Carte avec Marqueur'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: FlutterMap(
        options: const MapOptions(
          initialCenter: LatLng(33.5731, -7.5898),
          initialZoom: 13.0,
        ),
        children: [
          // Fond de carte
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.exercice_map_simple',
          ),
          // Marqueur
          MarkerLayer(
            markers: [
              Marker(
                point: const LatLng(33.5731, -7.5898), // Position du marqueur
                width: 80,
                height: 80,
                child: const Icon(
                  Icons.location_on,
                  color: Colors.red,
                  size: 50,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// EXERCICE 3 : Afficher Plusieurs Marqueurs
// ============================================================================
class Exercise3Screen extends StatelessWidget {
  const Exercise3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercice 3: 3 Villes du Maroc'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: FlutterMap(
        options: const MapOptions(
          initialCenter: LatLng(32.5, -7.0), // Centré pour voir les 3 villes
          initialZoom: 6.5,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.exercice_map_simple',
          ),
          MarkerLayer(
            markers: [
              // Marqueur 1 : Casablanca (Rouge)
              Marker(
                point: const LatLng(33.5731, -7.5898),
                width: 80,
                height: 80,
                child: const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.location_on, color: Colors.red, size: 40),
                    Text('Casa', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              // Marqueur 2 : Rabat (Bleu)
              Marker(
                point: const LatLng(33.9716, -6.8498),
                width: 80,
                height: 80,
                child: const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.location_on, color: Colors.blue, size: 40),
                    Text('Rabat', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              // Marqueur 3 : Marrakech (Vert)
              Marker(
                point: const LatLng(31.6295, -7.9811),
                width: 80,
                height: 80,
                child: const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.location_on, color: Colors.green, size: 40),
                    Text('Marrakech', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// EXERCICE 4 : Marqueurs avec Actions
// ============================================================================
class Exercise4Screen extends StatelessWidget {
  const Exercise4Screen({super.key});

  // Fonction pour afficher un message
  void showCityInfo(BuildContext context, String cityName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Vous avez cliqué sur $cityName'),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.orange,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercice 4: Cliquez sur les marqueurs'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: FlutterMap(
        options: const MapOptions(
          initialCenter: LatLng(33.7, -7.2),
          initialZoom: 8.0,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.exercice_map_simple',
          ),
          MarkerLayer(
            markers: [
              // Marqueur Casablanca
              Marker(
                point: const LatLng(33.5731, -7.5898),
                width: 80,
                height: 80,
                child: GestureDetector(
                  onTap: () => showCityInfo(context, 'Casablanca'),
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.location_on, color: Colors.red, size: 40),
                      Text('Casa', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
              // Marqueur Rabat
              Marker(
                point: const LatLng(33.9716, -6.8498),
                width: 80,
                height: 80,
                child: GestureDetector(
                  onTap: () => showCityInfo(context, 'Rabat'),
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.location_on, color: Colors.blue, size: 40),
                      Text('Rabat', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// EXERCICE 5 : Marqueur Personnalisé
// ============================================================================
class Exercise5Screen extends StatelessWidget {
  const Exercise5Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercice 5: Marqueur Custom'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: FlutterMap(
        options: const MapOptions(
          initialCenter: LatLng(33.6086, -7.6325), // Mosquée Hassan II
          initialZoom: 15.0,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.exercice_map_simple',
          ),
          MarkerLayer(
            markers: [
              Marker(
                point: const LatLng(33.6086, -7.6325), // Mosquée Hassan II
                width: 140,
                height: 100,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Bulle personnalisée
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ],
                        border: Border.all(color: Colors.orange, width: 2),
                      ),
                      child: const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.mosque, color: Colors.orange, size: 30),
                          SizedBox(height: 4),
                          Text(
                            'Mosquée Hassan II',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Flèche pointant vers le bas
                    const Icon(
                      Icons.arrow_drop_down,
                      color: Colors.orange,
                      size: 30,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

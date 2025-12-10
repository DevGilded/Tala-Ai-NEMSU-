import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

class MapTab extends StatefulWidget {
  const MapTab({super.key});

  @override
  State<MapTab> createState() => _MapTabState();
}

class _MapTabState extends State<MapTab> {
  late GoogleMapController _mapController;
  LatLng startingLocation = const LatLng(
    9.039833,
    126.216667,
  ); // 9°02'23.4"N 126°12'60.0"E
  Position? _currentPosition;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return;
    }

    if (permission == LocationPermission.deniedForever) return;

    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    setState(() {
      _currentPosition = position;
      startingLocation = LatLng(position.latitude, position.longitude);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          buildAppBar(),
          const SizedBox(height: 20),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      FullMapScreen(initialLocation: startingLocation),
                ),
              );
            },
            child: Container(
              width: 300,
              height: 300, // 1:1 ratio
              decoration: BoxDecoration(
                border: Border.all(color: Colors.brown, width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: startingLocation,
                  zoom: 15,
                ),
                markers: {
                  Marker(
                    markerId: const MarkerId('start'),
                    position: startingLocation,
                  ),
                },
                onMapCreated: (controller) => _mapController = controller,
                myLocationEnabled: true,
                zoomControlsEnabled: false,
                liteModeEnabled: true, // Optional: makes small map lightweight
              ),
            ),
          ),
        ],
      ),
    );
  }

  Container buildAppBar() => Container(
    color: const Color(0xFFF6F1E9),
    height: 100,
    child: Center(
      child: const Text(
        'Map',
        style: TextStyle(
          color: Color(0xFF4F200D),
          fontFamily: 'Copperplate_Gothic_Bold',
          fontWeight: FontWeight.bold,
          fontSize: 26,
          letterSpacing: 5.0,
        ),
      ),
    ),
  );
}

class FullMapScreen extends StatelessWidget {
  final LatLng initialLocation;

  const FullMapScreen({super.key, required this.initialLocation});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Full Map")),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: initialLocation,
          zoom: 15,
        ),
        markers: {
          Marker(markerId: const MarkerId('start'), position: initialLocation),
        },
        myLocationEnabled: true,
        zoomControlsEnabled: true,
      ),
    );
  }
}

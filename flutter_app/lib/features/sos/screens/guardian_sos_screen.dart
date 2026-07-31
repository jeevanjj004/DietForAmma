import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../repository/guardian_sos_repository.dart';

class GuardianSOSScreen extends StatefulWidget {
  const GuardianSOSScreen({super.key});

  @override
  State<GuardianSOSScreen> createState() =>
      _GuardianSOSScreenState();
}

class _GuardianSOSScreenState
    extends State<GuardianSOSScreen> {
  Map<String, dynamic>? sos;

  Timer? timer;

  bool loading = true;

  @override
  void initState() {
    super.initState();

    loadSOS();

    timer = Timer.periodic(
      const Duration(seconds: 5),
      (_) => loadSOS(),
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  Future<void> loadSOS() async {
    final result =
        await GuardianSOSRepository.instance.getActiveSOS();

    if (!mounted) return;

    setState(() {
      sos = result;
      loading = false;
    });
  }

  Future<void> openGoogleMaps() async {
    if (sos == null) return;

    final lat = sos!["latitude"];
    final lng = sos!["longitude"];

    final uri = Uri.parse(
      "https://www.google.com/maps/search/?api=1&query=$lat,$lng",
    );

    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (sos == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Guardian SOS"),
        ),
        body: const Center(
          child: Text(
            "No Active SOS",
            style: TextStyle(fontSize: 20),
          ),
        ),
      );
    }

    final latitude =
        double.parse(sos!["latitude"].toString());

    final longitude =
        double.parse(sos!["longitude"].toString());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        title: const Text("🚨 EMERGENCY SOS"),
      ),
      body: Column(
        children: [

          Expanded(
            flex: 2,
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: LatLng(
                  latitude,
                  longitude,
                ),
                zoom: 16,
              ),
              markers: {
                Marker(
                  markerId:
                      const MarkerId("mother"),
                  position: LatLng(
                    latitude,
                    longitude,
                  ),
                ),
              },
            ),
          ),

          Expanded(
            child: Padding(
              padding:
                  const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [

                  Text(
                    sos!["mother_username"],
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    sos!["message"],
                    style: const TextStyle(
                      fontSize: 18,
                    ),
                  ),

                  const Spacer(),

                  ElevatedButton.icon(
                    onPressed:
                        openGoogleMaps,
                    icon: const Icon(
                        Icons.map),
                    label: const Text(
                        "Open Google Maps"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
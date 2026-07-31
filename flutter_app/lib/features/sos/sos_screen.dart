import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../../services/sos_service.dart';

class SOSScreen extends StatefulWidget {
  const SOSScreen({super.key});

  @override
  State<SOSScreen> createState() => _SOSScreenState();
}

class _SOSScreenState extends State<SOSScreen> {
  bool loading = false;
  bool sosActive = false;

  Future<void> sendSOS() async {
    setState(() {
      loading = true;
    });

    try {
      bool enabled = await Geolocator.isLocationServiceEnabled();

      if (!enabled) {
        throw Exception("Location service is disabled.");
      }

      LocationPermission permission =
          await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.deniedForever) {
        throw Exception("Location permission permanently denied.");
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      await SOSService.instance.sendSOS(
        latitude: position.latitude,
        longitude: position.longitude,
      );

      setState(() {
        sosActive = true;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("SOS Alert Sent Successfully"),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
          ),
        );
      }
    }

    setState(() {
      loading = false;
    });
  }

  Future<void> cancelSOS() async {
    setState(() {
      loading = true;
    });

    try {
      await SOSService.instance.cancelSOS();

      setState(() {
        sosActive = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("SOS Cancelled"),
          ),
        );
      }
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Emergency SOS"),
      ),
      body: Center(
        child: loading
            ? const CircularProgressIndicator()
            : ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      sosActive ? Colors.green : Colors.red,
                  minimumSize: const Size(220, 70),
                ),
                onPressed: sosActive ? cancelSOS : sendSOS,
                child: Text(
                  sosActive ? "Cancel SOS" : "SEND SOS",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
      ),
    );
  }
}
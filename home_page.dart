import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../pages/map_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Position? posisi;

  Future<void> ambilLokasi() async {
    LocationPermission permission;

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    Position posisiBaru = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      posisi = posisiBaru;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 90, 112, 128),
      appBar: AppBar(
        title: const Text("Event Kampus Locator"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.location_on),
              label: const Text("Ambil Lokasi Sekarang"),
              onPressed: ambilLokasi,
            ),

            const SizedBox(height: 10),

            if (posisi != null) ...[
              Text("Latitude : ${posisi!.latitude}"),
              Text("Longitude : ${posisi!.longitude}"),
            ],

            const SizedBox(height: 15),

            ElevatedButton.icon(
              icon: const Icon(Icons.map),
              label: const Text("Lihat di Peta"),
              onPressed: posisi == null
                  ? null
                  : () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MapPage(
                            lat: posisi!.latitude,
                            lng: posisi!.longitude,
                          ),
                        ),
                      );
                    },
            ),

            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Daftar Event Kampus:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 10),

            const ListTile(
              leading: Icon(Icons.event),
              title: Text("Seminar Teknologi Informasi"),
              subtitle: Text("Jarak: 1.2 KM"),
            ),
            const ListTile(
              leading: Icon(Icons.event),
              title: Text("Workshop Flutter"),
              subtitle: Text("Jarak: 2.5 KM"),
            ),
            const ListTile(
              leading: Icon(Icons.event),
              title: Text("Lomba Coding Nasional"),
              subtitle: Text("Jarak: 3.1 KM"),
            ),
          ],
        ),
      ),
    );
  }
}

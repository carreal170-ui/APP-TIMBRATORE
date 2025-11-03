import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/timbrature_provider.dart';
import '../models/punch.dart';
import '../widgets/small_widgets.dart';
import 'package:intl/intl.dart';
import 'package:geolocator/geolocator.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _loading = false;

  Future<Position?> _getPosition() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return null;
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) return null;
      }
      if (permission == LocationPermission.deniedForever) return null;
      return await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    } catch (e) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TimbratureProvider>(context);
    final today = DateTime.now();

    return Scaffold(
      appBar: AppBar(title: const Text('Timbrature')),
      body: Column(
        children: [
          const SizedBox(height: 18),
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(220, 80),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              onPressed: _loading ? null : () async {
                setState(() { _loading = true; });
                String kind = 'in';
                final last = provider.punches.isNotEmpty ? provider.punches.first : null;
                if (last != null && last.kind == 'in') kind = 'out';

                double? lat; double? lng;
                final pos = await _getPosition();
                if (pos != null) { lat = pos.latitude; lng = pos.longitude; }

                final p = Punch(timestamp: DateTime.now(), kind: kind, latitude: lat, longitude: lng);
                await provider.addPunch(p);
                setState(() { _loading = false; });
                final snack = SnackBar(content: Text(kind == 'in' ? 'Timbrato: Entrata' : 'Timbrato: Uscita'));
                if (mounted) ScaffoldMessenger.of(context).showSnackBar(snack);
              },
              child: _loading ? const CircularProgressIndicator() : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.fingerprint, size: 28),
                  SizedBox(height: 6),
                  Text('Timbra', style: TextStyle(fontSize: 18)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Align(
                alignment: Alignment.centerLeft,
                child: Text('Storia di oggi', style: Theme.of(context).textTheme.titleMedium)),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async => provider.loadAll(),
              child: ListView(
                children: provider.punchesForDay(today).map((p) => punchTile(context, p.timestamp, p.kind, lat: p.latitude, lng: p.longitude)).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

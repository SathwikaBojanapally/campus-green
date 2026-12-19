import 'package:flutter/material.dart';
import 'package:green_campus_client/green_campus_client.dart';
import '../client.dart';
import '../config.dart';

class CarpoolScreen extends StatefulWidget {
  final UserDoc user;

  const CarpoolScreen({super.key, required this.user});

  @override
  State<CarpoolScreen> createState() => _CarpoolScreenState();
}

class _CarpoolScreenState extends State<CarpoolScreen> {
  List<RideDoc> _rides = [];
  bool _loading = true;
  String _fromLoc = localities[0].id;
  String _toLoc = localities[1].id;
  final int _seats = 3;
  bool _posting = false;

  @override
  void initState() {
    super.initState();
    _loadRides();
  }

  Future<void> _loadRides() async {
    setState(() => _loading = true);
    try {
      final rides = await client.carpool.getOpenRides();
      setState(() {
        _rides = rides;
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
    }
  }

  Future<void> _postRide() async {
    setState(() => _posting = true);
    try {
      final from = localities.firstWhere((l) => l.id == _fromLoc);
      final to = localities.firstWhere((l) => l.id == _toLoc);

      await client.carpool.postRide(
        widget.user.id!,
        widget.user.name,
        from.id,
        to.id,
        from.lat,
        from.lng,
        to.lat,
        to.lng,
        _seats,
        'Main Gate',
        'TS 09 AB 1234',
      );
      setState(() => _posting = false);
      _loadRides();
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ride posted successfully!')));
    } catch (e) {
      setState(() => _posting = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Campus Carpool', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('Post a Ride', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: _fromLoc,
                    decoration: const InputDecoration(labelText: 'From Locality', border: OutlineInputBorder()),
                    items: localities.map((l) => DropdownMenuItem(value: l.id, child: Text(l.name))).toList(),
                    onChanged: (val) => setState(() => _fromLoc = val ?? _fromLoc),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: _toLoc,
                    decoration: const InputDecoration(labelText: 'To Locality', border: OutlineInputBorder()),
                    items: localities.map((l) => DropdownMenuItem(value: l.id, child: Text(l.name))).toList(),
                    onChanged: (val) => setState(() => _toLoc = val ?? _toLoc),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white, padding: const EdgeInsets.all(12)),
                    onPressed: _posting ? null : _postRide,
                    child: _posting ? const CircularProgressIndicator(color: Colors.white) : const Text('Post Ride'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text('Available Rides', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _rides.isEmpty
                    ? const Center(child: Text('No open carpool rides found.'))
                    : ListView.builder(
                        itemCount: _rides.length,
                        itemBuilder: (context, index) {
                          final r = _rides[index];
                          return Card(
                            child: ListTile(
                              leading: const Icon(Icons.directions_car, color: Colors.blue),
                              title: Text('Driver: ${r.driverName} (${r.distanceKm.toStringAsFixed(1)} km)'),
                              subtitle: Text('From ${r.fromId} to ${r.toId} • Seats left: ${r.seatsLeft}'),
                              trailing: ElevatedButton(
                                style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Joined ride!')));
                                },
                                child: const Text('Join'),
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}

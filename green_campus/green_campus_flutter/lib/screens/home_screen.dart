import 'package:flutter/material.dart';
import 'package:green_campus_client/green_campus_client.dart';

class HomeScreen extends StatelessWidget {
  final UserDoc user;
  final CampusStats? stats;
  final List<UserDoc> topStudents;
  final VoidCallback onNavigateScan;
  final VoidCallback onNavigateCarpool;
  final VoidCallback onNavigateRewards;

  const HomeScreen({
    super.key,
    required this.user,
    required this.stats,
    required this.topStudents,
    required this.onNavigateScan,
    required this.onNavigateCarpool,
    required this.onNavigateRewards,
  });

  @override
  Widget build(BuildContext context) {
    final spendable = user.lifetimePoints - user.pointsSpent;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: Colors.green.shade50,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Campus estimated impact', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green)),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _metricItem('Total CO₂ Avoided', '${stats?.totalCo2.toStringAsFixed(1) ?? '0.0'} kg'),
                    _metricItem('Total Actions', '${stats?.totalActions ?? 0}'),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Hello, ${user.name}!', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _statBadge('Lifetime Points', '${user.lifetimePoints}', Colors.orange),
                    _statBadge('Spendable', '$spendable', Colors.green),
                    _statBadge('CO₂ Saved', '${user.lifetimeCo2.toStringAsFixed(1)} kg', Colors.blue),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text('Quick Actions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, padding: const EdgeInsets.all(12)),
                onPressed: onNavigateScan,
                icon: const Icon(Icons.camera_alt),
                label: const Text('Scan Waste'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white, padding: const EdgeInsets.all(12)),
                onPressed: onNavigateCarpool,
                icon: const Icon(Icons.directions_car),
                label: const Text('Carpool'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, foregroundColor: Colors.white, padding: const EdgeInsets.all(12)),
          onPressed: onNavigateRewards,
          icon: const Icon(Icons.card_giftcard),
          label: const Text('Redeem Rewards'),
        ),
        const SizedBox(height: 24),
        const Text('Top Students', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        ...topStudents.take(3).map((s) => ListTile(
              leading: CircleAvatar(
                backgroundImage: s.photoURL.isNotEmpty ? NetworkImage(s.photoURL) : null,
                child: s.photoURL.isEmpty ? const Icon(Icons.person) : null,
              ),
              title: Text(s.name),
              subtitle: Text(s.department),
              trailing: Text('${s.lifetimePoints} pts', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
            )),
      ],
    );
  }

  Widget _metricItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green)),
        Text(label, style: const TextStyle(color: Colors.black54, fontSize: 12)),
      ],
    );
  }

  Widget _statBadge(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }
}

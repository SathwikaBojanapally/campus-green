import 'package:flutter/material.dart';
import 'package:green_campus_client/green_campus_client.dart';
import '../config.dart';

class OnboardingScreen extends StatefulWidget {
  final UserDoc user;
  final Function(UserDoc) onComplete;

  const OnboardingScreen({super.key, required this.user, required this.onComplete});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  String _selectedDept = departments[0].id;
  String _selectedYear = years[0];
  bool _saving = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Welcome to Green Campus')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Set up your campus profile',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Help your department win the sustainability leaderboard!',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),
            DropdownButtonFormField<String>(
              value: _selectedDept,
              decoration: const InputDecoration(labelText: 'Department', border: OutlineInputBorder()),
              items: departments.map((d) => DropdownMenuItem(value: d.id, child: Text(d.name))).toList(),
              onChanged: (val) => setState(() => _selectedDept = val ?? _selectedDept),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedYear,
              decoration: const InputDecoration(labelText: 'Year / Role', border: OutlineInputBorder()),
              items: years.map((y) => DropdownMenuItem(value: y, child: Text(y))).toList(),
              onChanged: (val) => setState(() => _selectedYear = val ?? _selectedYear),
            ),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
              ),
              onPressed: _saving
                  ? null
                  : () async {
                      setState(() => _saving = true);
                      try {
                        widget.user.department = _selectedDept;
                        widget.user.year = _selectedYear;
                        widget.user.onboarded = true;
                        widget.onComplete(widget.user);
                      } finally {
                        setState(() => _saving = false);
                      }
                    },
              child: _saving
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text('Get Started', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}

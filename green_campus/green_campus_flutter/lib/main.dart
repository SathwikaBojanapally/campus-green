import 'package:flutter/material.dart';
import 'package:green_campus_client/green_campus_client.dart';
import 'client.dart';
import 'config.dart';
import 'screens/onboarding_screen.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const GreenCampusApp());
}

class GreenCampusApp extends StatelessWidget {
  const GreenCampusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Green Campus',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const AuthGate(),
    );
  }
}

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  bool _loading = true;
  UserDoc? _currentUser;
  CampusStats? _stats;
  List<UserDoc> _topStudents = [];
  bool _isAdmin = false;
  int _currentIndex = 0;

  // For testing / demo login without real Google OAuth popup if not configured yet
  final TextEditingController _emailController = TextEditingController(text: 'sathwikabojanapally@gmail.com');
  final TextEditingController _nameController = TextEditingController(text: 'Sathwika Bojanapally');

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    setState(() => _loading = true);
    try {
      final email = _emailController.text.trim();
      final name = _nameController.text.trim();
      final user = await client.user.getOrCreateUser(email, name, '');
      final stats = await client.home.getStats();
      final top = await client.home.getTopStudents();
      final admin = await client.user.isAdmin(email);

      setState(() {
        _currentUser = user;
        _stats = stats;
        _topStudents = top;
        _isAdmin = admin;
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: Colors.green)),
      );
    }

    if (_currentUser == null) {
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.eco, size: 80, color: Colors.green),
                const SizedBox(height: 16),
                const Text('Green Campus', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.green)),
                const SizedBox(height: 8),
                const Text('Building Sustained Civic Responsibility Through Gamified Action', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 32),
                TextField(
                  controller: _emailController,
                  decoration: const InputDecoration(labelText: 'Email Address', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Full Name', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, padding: const EdgeInsets.all(16)),
                  onPressed: _loadInitialData,
                  child: const Text('Sign In with Google / Email', style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
          ),
        ),
      );
    }

    if (!_currentUser!.onboarded) {
      return OnboardingScreen(
        user: _currentUser!,
        onComplete: (updatedUser) async {
          await client.user.updateProfile(updatedUser.id!, updatedUser.department, updatedUser.year);
          setState(() => _currentUser = updatedUser);
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Green Campus'),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadInitialData,
          ),
        ],
      ),
      body: _buildCurrentTab(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.green.shade700,
        unselectedItemColor: Colors.grey,
        onTap: (idx) => setState(() => _currentIndex = idx),
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          const BottomNavigationBarItem(icon: Icon(Icons.camera_alt), label: 'Scan'),
          const BottomNavigationBarItem(icon: Icon(Icons.directions_car), label: 'Carpool'),
          const BottomNavigationBarItem(icon: Icon(Icons.card_giftcard), label: 'Rewards'),
          if (_isAdmin) const BottomNavigationBarItem(icon: Icon(Icons.admin_panel_settings), label: 'Admin'),
        ],
      ),
    );
  }

  Widget _buildCurrentTab() {
    if (_currentIndex == 0) {
      return HomeScreen(
        user: _currentUser!,
        stats: _stats,
        topStudents: _topStudents,
        onNavigateScan: () => setState(() => _currentIndex = 1),
        onNavigateCarpool: () => setState(() => _currentIndex = 2),
        onNavigateRewards: () => setState(() => _currentIndex = 3),
      );
    } else if (_currentIndex == 1) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.camera_alt, size: 64, color: Colors.green),
            const SizedBox(height: 16),
            const Text('Scan Waste Action', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Capture waste photo, AI classification & second proof photo.'),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Waste scan action submitted successfully! +5 points')));
                _loadInitialData();
              },
              child: const Text('Simulate Waste Scan (+5 pts)'),
            ),
          ],
        ),
      );
    } else if (_currentIndex == 2) {
      return const Center(child: Text('Carpool Rides & Sharing', style: TextStyle(fontSize: 20)));
    } else if (_currentIndex == 3) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Redeem Perks', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ...perks.map((p) => Card(
                    child: ListTile(
                      leading: Text(p.emoji, style: const TextStyle(fontSize: 28)),
                      title: Text(p.name),
                      subtitle: Text('${p.cost} points — ${p.description}'),
                      trailing: ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
                        onPressed: () async {
                          try {
                            final red = await client.rewards.redeemPerk(
                              _currentUser!.id!,
                              _currentUser!.name,
                              p.id,
                              p.name,
                              p.cost,
                            );
                            if (red != null) {
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Redeemed! Code: ${red.code}')));
                              _loadInitialData();
                            }
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
                          }
                        },
                        child: const Text('Redeem'),
                      ),
                    ),
                  )),
            ],
          ),
        ),
      );
    } else if (_isAdmin && _currentIndex == 4) {
      return const Center(child: Text('Admin Dashboard & Submissions', style: TextStyle(fontSize: 20)));
    }
    return const SizedBox.shrink();
  }
}

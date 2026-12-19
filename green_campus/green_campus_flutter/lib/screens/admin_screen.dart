import 'package:flutter/material.dart';
import 'package:green_campus_client/green_campus_client.dart';
import '../client.dart';

class AdminScreen extends StatefulWidget {
  final UserDoc user;

  const AdminScreen({super.key, required this.user});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  List<ActionDoc> _actions = [];
  List<RedemptionDoc> _redemptions = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadAdminData();
  }

  Future<void> _loadAdminData() async {
    setState(() => _loading = true);
    try {
      final actions = await client.admin.getRecentSubmissions(widget.user.email);
      final redemptions = await client.admin.getAllRedemptions(widget.user.email);
      setState(() {
        _actions = actions;
        _redemptions = redemptions;
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          const TabBar(
            labelColor: Colors.green,
            tabs: [
              Tab(text: 'Submissions'),
              Tab(text: 'Reward Codes'),
            ],
          ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : TabBarView(
                    children: [
                      ListView.builder(
                        itemCount: _actions.length,
                        itemBuilder: (context, index) {
                          final a = _actions[index];
                          return ListTile(
                            title: Text('${a.userName} - ${a.actionType} (${a.points} pts)'),
                            subtitle: Text('Status: ${a.status} • CO₂: ${a.co2Saved} kg'),
                            trailing: a.status == 'ok'
                                ? ElevatedButton(
                                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
                                    onPressed: () async {
                                      await client.action.flagAction(widget.user.email, a.id!);
                                      _loadAdminData();
                                    },
                                    child: const Text('Flag'),
                                  )
                                : const Text('Flagged', style: TextStyle(color: Colors.red)),
                          );
                        },
                      ),
                      ListView.builder(
                        itemCount: _redemptions.length,
                        itemBuilder: (context, index) {
                          final r = _redemptions[index];
                          return ListTile(
                            title: Text('${r.userName} - ${r.perkName}'),
                            subtitle: Text('Code: ${r.code} • Status: ${r.status}'),
                            trailing: r.status == 'new'
                                ? ElevatedButton(
                                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
                                    onPressed: () async {
                                      await client.rewards.adminMarkUsed(widget.user.email, r.id!);
                                      _loadAdminData();
                                    },
                                    child: const Text('Mark Used'),
                                  )
                                : const Text('Used', style: TextStyle(color: Colors.grey)),
                          );
                        },
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

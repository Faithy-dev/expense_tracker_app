import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool biometricsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              /// HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 20,
                        backgroundColor: Color(0xFF0A3C91),
                        child: Icon(Icons.person, color: Colors.white),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        "Sovereign Ledger",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Color(0xFF0A3C91),
                        ),
                      )
                    ],
                  ),
                  _iconButton(Icons.notifications_none)
                ],
              ),

              const SizedBox(height: 24),

              /// PROFILE CARD
              Container(
                padding: const EdgeInsets.all(16),
                decoration: _cardDecoration(),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Stack(
                          children: [
                            CircleAvatar(
                              radius: 30,
                              backgroundImage:
                                  const AssetImage("assets/faithpic.jpg"),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                height: 18,
                                width: 18,
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(10),
                                  border:
                                      Border.all(color: Colors.white, width: 2),
                                ),
                                child: const Icon(Icons.check,
                                    size: 10, color: Colors.white),
                              ),
                            )
                          ],
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Yourfavoriteswe",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: Color(0xFF0A3C91),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: const Color(0xFF0A3C91).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text(
                                "PRO MEMBER",
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF0A3C91),
                                ),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                    const Icon(Icons.chevron_right, color: Colors.grey)
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                      child: _smallCard(
                          Icons.work, "Default Ledger", "Main Savings")),
                  const SizedBox(width: 12),
                  Expanded(child: _premiumCard()),
                ],
              ),

              const SizedBox(height: 24),

              _groupTitle("Security & Access"),
              _settingsCard([
                _settingItem(Icons.fingerprint, "Biometrics",
                    "FaceID or TouchID Enabled",
                    toggle: true),
                _settingItem(
                    Icons.lock, "Security PIN", "Last updated 12 days ago"),
                _settingItem(
                    Icons.lock, "User Password", "Last updated 5 days ago"),
                _settingItem(Icons.lock, "Two-Factor Authentication",
                    "Last updated 1 month ago"),
              ]),

              const SizedBox(height: 20),

              _groupTitle("Data Management"),
              _settingsCard([
                _settingItem(
                  Icons.download,
                  "Export Data",
                  "CSV, PDF, or JSON",
                  onTap: () => _exportToCSV(context),
                ),
                _settingItem(Icons.cloud, "Cloud Backup", "Auto-sync enabled"),
                _settingItem(Icons.bar_chart, "User Analytics",
                    "Real-time insights available"),
              ]),

              const SizedBox(height: 20),

              _groupTitle("Preferences"),
              _settingsCard([
                _settingItem(Icons.public, "Currency", "USD (\$)"),
                _settingItem(Icons.language, "Language", "English (US)"),
                _settingItem(
                    Icons.help_outline, "Help Center", "FAQs and support"),
              ]),

              const SizedBox(height: 24),

              GestureDetector(
                onTap: () {},
                child: Container(
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.red.withOpacity(0.2)),
                  ),
                  child: const Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.logout, color: Colors.red),
                        SizedBox(width: 8),
                        Text(
                          "Sign Out",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Sovereign Ledger V2.4.0",
                style: TextStyle(fontSize: 10, color: Colors.grey),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _iconButton(IconData icon) {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: Colors.grey),
    );
  }

  Widget _smallCard(IconData icon, String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF0A3C91)),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontSize: 10, color: Colors.grey)),
          Text(
            subtitle,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _premiumCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF0A3C91),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.flash_on, color: Colors.white),
          SizedBox(height: 10),
          Text("Upgrade To",
              style: TextStyle(fontSize: 10, color: Colors.white70)),
          Text(
            "Sovereign Exec",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _groupTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          title.toUpperCase(),
          style: const TextStyle(fontSize: 10, color: Colors.grey),
        ),
      ),
    );
  }

  Widget _settingsCard(List<Widget> children) {
    return Container(
      decoration: _cardDecoration(),
      child: Column(children: children),
    );
  }

  Widget _settingItem(IconData icon, String title, String subtitle,
      {bool toggle = false, VoidCallback? onTap}) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: const Color(0xFF0A3C91), size: 18),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 11)),
      trailing: toggle
          ? Switch(
              value: biometricsEnabled,
              onChanged: (v) {
                setState(() => biometricsEnabled = v);
              },
            )
          : const Icon(Icons.chevron_right, color: Colors.grey),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.03),
          blurRadius: 10,
          offset: const Offset(0, 5),
        )
      ],
    );
  }

  Future<void> _exportToCSV(BuildContext context) async {
    try {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Generating CSV...")),
      );

      final String csvData = "Date,Title,Category,Amount\n"
          "2026-10-12,Apple Store,Technology,-1299.00\n"
          "2026-10-12,The Gilded Fork,Dining,-142.50\n"
          "2026-10-11,Dividend Payout,Investment,450.00\n"
          "2026-10-11,Uber Ride,Transport,-24.50\n"
          "2026-09-12,Whole Foods,Groceries,-184.20\n";

      final Directory tempDir = await getTemporaryDirectory();
      final File file = File('${tempDir.path}/transactions_export.csv');
      await file.writeAsString(csvData);

      await Share.shareXFiles(
        [XFile(file.path)],
        text: 'My Transactions Export',
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Export Error: \$e")),
        );
      }
    }
  }
}

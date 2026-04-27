import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import 'screens/overview_screen.dart';
import 'screens/budget_screen.dart';
import 'screens/insights_screen.dart';
import 'screens/settings_screen.dart';

class AppRoot extends StatefulWidget {
  const AppRoot({super.key});

  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  int index = 0;

  final screens = const [
    OverviewScreen(),
    BudgetScreen(),
    InsightsScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: index,
        children: screens,
      ),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFF0A3C91),
          borderRadius: BorderRadius.circular(40),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildTab(
              SolarIconsOutline.widget_4,
              SolarIconsBold.widget_4,
              0,
              "Overview",
            ),
            _buildTab(
              SolarIconsOutline.wallet2,
              SolarIconsBold.wallet2,
              1,
              "Budget",
            ),
            _buildTab(
              SolarIconsOutline.chart_2,
              SolarIconsBold.chart_2,
              2,
              "Insights",
            ),
            _buildTab(
              SolarIconsOutline.settings,
              SolarIconsBold.settings,
              3,
              "Settings",
            ),
          ],
        ),
      ),
    );
  }

  /// 🔵 TAB BUILDER
  Widget _buildTab(
    IconData outlineIcon,
    IconData boldIcon,
    int i,
    String label,
  ) {
    final isSelected = index == i;

    return GestureDetector(
      onTap: () => setState(() => index = i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color.fromARGB(255, 20, 130, 248)
              : const Color(0xFF0A3C91),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? boldIcon : outlineIcon,
              color: isSelected ? Colors.white : Colors.white70,
              size: 22,
            ),
            if (isSelected) ...[
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}

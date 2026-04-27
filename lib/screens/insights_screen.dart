import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: const Color(0xFF0A3C91),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.flash_on, color: Colors.white),
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        "Sovereign Ledger",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      )
                    ],
                  ),
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.notifications_none),
                  )
                ],
              ),

              const SizedBox(height: 20),

              const Text(
                "Performance Analytics",
                style: TextStyle(fontSize: 10, color: Colors.grey),
              ),
              const SizedBox(height: 4),
              const Text(
                "Financial Insights",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              /// TOGGLE
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    _toggleItem("Daily", false),
                    _toggleItem("Weekly", false),
                    _toggleItem("Monthly", true),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// SPENDING VELOCITY
              _card(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Spending Velocity",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text("12.4%"),
                        )
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: List.generate(7, (i) {
                        final values = [0.4, 0.6, 0.8, 0.5, 0.7, 0.9, 0.8];
                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            child: Container(
                              height: 100,
                              alignment: Alignment.bottomCenter,
                              child: Container(
                                height: values[i] * 100,
                                decoration: BoxDecoration(
                                  color: i == 5
                                      ? const Color(0xFF0A3C91)
                                      : const Color(0xFF0A3C91)
                                          .withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _day("MON"),
                        _day("TUE"),
                        _day("WED"),
                        _day("THU"),
                        _day("FRI"),
                        _day("SAT"),
                        _day("SUN"),
                      ],
                    )
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// PIE CHART
              _card(
                child: Row(
                  children: [
                    SizedBox(
                      width: 140,
                      height: 140,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          PieChart(
                            PieChartData(
                              sectionsSpace: 4,
                              centerSpaceRadius: 40,
                              sections: _pieSections(),
                            ),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Text("Total", style: TextStyle(fontSize: 10)),
                              Text("\$14.2k",
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                            ],
                          )
                        ],
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        children: _legendItems(),
                      ),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// SAVINGS
              _card(
                child: Column(
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.trending_up),
                        SizedBox(width: 10),
                        Text("Savings Propensity",
                            style: TextStyle(fontWeight: FontWeight.bold))
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text("Target Met"),
                        Text("92%",
                            style: TextStyle(fontWeight: FontWeight.bold))
                      ],
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: 0.92,
                        minHeight: 10,
                      ),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// SUGGESTION
              _card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Smart Suggestions",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Container(
                          width: 45,
                          height: 45,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.flash_on),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text("Optimize Subscriptions",
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                              SizedBox(height: 4),
                              Text(
                                  "You have 3 overlapping services. Save \$34/mo.",
                                  style: TextStyle(fontSize: 12)),
                            ],
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// PIE DATA
  List<PieChartSectionData> _pieSections() {
    final data = [
      {"value": 45.0, "color": Colors.indigo},
      {"value": 25.0, "color": Colors.indigoAccent},
      {"value": 15.0, "color": Colors.green},
      {"value": 15.0, "color": Colors.grey},
    ];

    return data
        .map((e) => PieChartSectionData(
              value: e["value"] as double,
              color: e["color"] as Color,
              radius: 20,
              title: "",
            ))
        .toList();
  }

  List<Widget> _legendItems() {
    final labels = ["Housing", "Investments", "Lifestyle", "Others"];
    final values = ["45%", "25%", "15%", "15%"];
    final colors = [
      Colors.indigo,
      Colors.indigoAccent,
      Colors.green,
      Colors.grey
    ];

    return List.generate(labels.length, (i) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: colors[i],
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(labels[i]),
              ],
            ),
            Text(values[i]),
          ],
        ),
      );
    });
  }

  static Widget _toggleItem(String text, bool active) {
    return Expanded(
      child: Container(
        height: 36,
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: active ? Colors.black : Colors.grey,
          ),
        ),
      ),
    );
  }

  static Widget _day(String d) {
    return Text(d, style: const TextStyle(fontSize: 10, color: Colors.grey));
  }

  static Widget _card({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: child,
    );
  }
}

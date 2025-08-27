import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Revenue Dashboard',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const DashboardPage(),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  // Dummy data
  final List<Map<String, dynamic>> revenueData = const [
    {"month": "Jan", "value": 12000},
    {"month": "Feb", "value": 15000},
    {"month": "Mar", "value": 10000},
    {"month": "Apr", "value": 18000},
  ];

  final List<Map<String, dynamic>> categoryData = const [
    {"category": "Product A", "value": 25000},
    {"category": "Product B", "value": 15000},
    {"category": "Product C", "value": 20000},
  ];

  @override
  Widget build(BuildContext context) {
    double totalRevenue =
        revenueData.fold(0, (sum, item) => sum + item["value"]);
    double growth = ((revenueData.last["value"] - revenueData.first["value"]) /
            revenueData.first["value"]) *
        100;

    return Scaffold(
      appBar: AppBar(title: const Text("📊 Revenue Dashboard")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // KPI cards
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _kpiCard("Total Revenue", "\$${totalRevenue.toStringAsFixed(0)}"),
                _kpiCard("Growth", "${growth.toStringAsFixed(1)}%"),
                _kpiCard("Top Product", "Product A"),
              ],
            ),
            const SizedBox(height: 20),

            // Line Chart
            _chartCard(
              "Revenue Trend (Line Chart)",
              SizedBox(
                height: 200,
                child: LineChart(
                  LineChartData(
                    titlesData: FlTitlesData(
                      leftTitles: AxisTitles(
                          sideTitles:
                              SideTitles(showTitles: true, reservedSize: 40)),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            int index = value.toInt();
                            if (index >= 0 && index < revenueData.length) {
                              return Text(revenueData[index]["month"]);
                            }
                            return const Text('');
                          },
                        ),
                      ),
                    ),
                    lineBarsData: [
                      LineChartBarData(
                        spots: revenueData
                            .asMap()
                            .entries
                            .map((e) =>
                                FlSpot(e.key.toDouble(), e.value["value"].toDouble()))
                            .toList(),
                        isCurved: true,
                        color: Colors.blue,
                        barWidth: 3,
                        belowBarData: BarAreaData(show: true, color: Colors.blue.withOpacity(0.3)),
                      )
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Bar Chart
            _chartCard(
              "Monthly Revenue (Bar Chart)",
              SizedBox(
                height: 200,
                child: BarChart(
                  BarChartData(
                    barGroups: revenueData
                        .asMap()
                        .entries
                        .map(
                          (e) => BarChartGroupData(
                            x: e.key,
                            barRods: [
                              BarChartRodData(
                                toY: e.value["value"].toDouble(),
                                color: Colors.orange,
                              )
                            ],
                          ),
                        )
                        .toList(),
                    titlesData: FlTitlesData(
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            int index = value.toInt();
                            if (index >= 0 && index < revenueData.length) {
                              return Text(revenueData[index]["month"]);
                            }
                            return const Text('');
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Pie Chart
            _chartCard(
              "Revenue by Product (Pie Chart)",
              SizedBox(
                height: 200,
                child: PieChart(
                  PieChartData(
                    sections: categoryData
                        .map((e) => PieChartSectionData(
                              value: e["value"].toDouble(),
                              title: e["category"],
                              color: e["category"] == "Product A"
                                  ? Colors.green
                                  : e["category"] == "Product B"
                                      ? Colors.purple
                                      : Colors.red,
                              radius: 60,
                              titleStyle: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12),
                            ))
                        .toList(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _kpiCard(String title, String value) {
    return Card(
      elevation: 3,
      child: Container(
        padding: const EdgeInsets.all(12),
        width: 110,
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(fontSize: 16, color: Colors.blue)),
          ],
        ),
      ),
    );
  }

  Widget _chartCard(String title, Widget chart) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            chart,
          ],
        ),
      ),
    );
  }
}

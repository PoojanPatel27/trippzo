import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fl_chart/fl_chart.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {

  double totalSpent = 0;
  List<double> dailyData = [];

  double maxSpend = 0;
  double avgSpend = 0;

  bool isSummary = true;
  Map<String, double> categoryData = {};

  @override
  void initState() {
    super.initState();
    loadReportData();
  }

  void loadReportData() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> expenses = prefs.getStringList("expenses") ?? [];

    Map<String, double> dailyMap = {};
    Map<String, double> catMap = {};

    double total = 0;

    Set<String> uniqueExpenses = expenses.toSet();

    for (String exp in uniqueExpenses) {
      exp = exp.replaceAll("{", "").replaceAll("}", "");

      Map<String, String> map = {};
      List<String> pairs = exp.split(", ");

      for (var pair in pairs) {
        int index = pair.indexOf(":");
        if (index != -1) {
          String key = pair.substring(0, index).trim();
          String value = pair.substring(index + 1).trim();
          value = value.replaceAll(",", "");
          map[key] = value;
        }
      }

      double amount = double.tryParse(map["amount"] ?? "0") ?? 0;

      String rawDate = map["date"] ?? "Today";
      String category = map["category"] ?? "other";

      // DATE PARSE
      DateTime parsedDate;
      try {
        if (rawDate == "Today") {
          parsedDate = DateTime.now();
        } else {
          List<String> parts = rawDate.split("/");
          parsedDate = DateTime(
            int.parse(parts[2]),
            int.parse(parts[1]),
            int.parse(parts[0]),
          );
        }
      } catch (e) {
        parsedDate = DateTime.now();
      }

      String dateKey =
          "${parsedDate.year}-${parsedDate.month}-${parsedDate.day}";

      total += amount;

      // DAILY DATA
      if (dailyMap.containsKey(dateKey)) {
        dailyMap[dateKey] = dailyMap[dateKey]! + amount;
      } else {
        dailyMap[dateKey] = amount;
      }

      // CATEGORY DATA
      if (catMap.containsKey(category)) {
        catMap[category] = catMap[category]! + amount;
      } else {
        catMap[category] = amount;
      }
    }

    var sortedKeys = dailyMap.keys.toList()
      ..sort((a, b) => a.compareTo(b));

    List<double> values =
    sortedKeys.map((k) => dailyMap[k]!).toList();

    double max = 0;
    double avg = 0;

    if (values.isNotEmpty) {
      max = values.reduce((a, b) => a > b ? a : b);
      avg = values.reduce((a, b) => a + b) / values.length;
    }

    setState(() {
      totalSpent = total;
      dailyData = values;
      maxSpend = max;
      avgSpend = avg;
      categoryData = catMap;
    });
  }

  List<FlSpot> getSpots() {
    List<FlSpot> spots = [];
    for (int i = 0; i < dailyData.length; i++) {
      spots.add(FlSpot(i.toDouble(), dailyData[i]));
    }
    return spots;
  }

  List<FlSpot> getAvgSpots() {
    List<FlSpot> spots = [];
    for (int i = 0; i < dailyData.length; i++) {
      spots.add(FlSpot(i.toDouble(), avgSpend));
    }
    return spots;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),

      body: SafeArea(
        child: Column(
          children: [

            // HEADER
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
                children: const [
                  Text("Report",
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold)),
                  CircleAvatar(
                    backgroundColor: Colors.red,
                    child: Icon(Icons.notifications,
                        color: Colors.white),
                  )
                ],
              ),
            ),

            // TOGGLE
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                children: [

                  // SUMMARY
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() => isSummary = true);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: isSummary
                              ? Colors.blue
                              : Colors.transparent,
                          borderRadius:
                          BorderRadius.circular(25),
                        ),
                        child: Center(
                          child: Text(
                            "Summary",
                            style: TextStyle(
                              color: isSummary
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // CATEGORY
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() => isSummary = false);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: !isSummary
                              ? Colors.blue
                              : Colors.transparent,
                          borderRadius:
                          BorderRadius.circular(25),
                        ),
                        child: Center(
                          child: Text(
                            "Category",
                            style: TextStyle(
                              color: !isSummary
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // TOTAL
            Text("Budget Spent",
                style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade600)),

            Text(
              "Rs.${totalSpent.toStringAsFixed(0)}",
              style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            // CHART SWITCH
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: isSummary
                  ? _buildLineChart()
                  : _buildPieChart(),
            )
          ],
        ),
      ),
    );
  }



  Widget _buildLineChart() {
    return Column(
      children: [
        SizedBox(
          height: 180,
          child: LineChart(
            LineChartData(
              gridData: FlGridData(show: false),
              titlesData: FlTitlesData(
                show: true,


                topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),


                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: 5000,
                    getTitlesWidget: (value, meta) {
                      return Text(
                        "${(value / 1000).toInt()}k",
                        style: const TextStyle(fontSize: 10),
                      );
                    },
                  ),
                ),


                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: 1,
                    getTitlesWidget: (value, meta) {
                      int index = value.toInt();

                      if (index >= dailyData.length) {
                        return const SizedBox();
                      }


                      return Text(
                        "D${index + 1}",
                        style: const TextStyle(fontSize: 10),
                      );
                    },
                  ),
                ),
              ),
              borderData: FlBorderData(show: false),
              lineBarsData: [


                LineChartBarData(
                  spots: getSpots(),
                  isCurved: true,
                  color: Colors.blue,
                  barWidth: 3,
                  belowBarData: BarAreaData(
                    show: true,
                    color: Colors.blue.withOpacity(0.2),
                  ),
                ),


                LineChartBarData(
                  spots: getAvgSpots(),
                  isCurved: true,
                  curveSmoothness: 0.5,
                  color: Colors.red,
                  barWidth: 2,
                  dotData: FlDotData(show: false),
                ),
              ], 
            ),
          ),
        ),

        const SizedBox(height: 10),

        Row(
          mainAxisAlignment:
          MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                const Text("Max. daily spent"),
                Text("Rs.${maxSpend.toStringAsFixed(0)}",
                    style: const TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold))
              ],
            ),
            Column(
              crossAxisAlignment:
              CrossAxisAlignment.end,
              children: [
                const Text("Avg. daily spent"),
                Text("Rs.${avgSpend.toStringAsFixed(0)}",
                    style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold))
              ],
            ),
          ],
        )
      ],
    );
  }



  Widget _buildPieChart() {
    if (categoryData.isEmpty) {
      return const Center(child: Text("No Data"));
    }

    List<Color> colors = [
      Colors.deepPurple,
      Colors.purple,
      Colors.blue,
      Colors.orange,
      Colors.green,
    ];

    int i = 0;

    return SizedBox(
      height: 200,
      child: PieChart(
        PieChartData(
          sections: categoryData.entries.map((entry) {
            return PieChartSectionData(
              value: entry.value,
              title: entry.key,
              color: colors[i++ % colors.length],
              radius: 80,
              titleStyle: const TextStyle(
                fontSize: 12,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
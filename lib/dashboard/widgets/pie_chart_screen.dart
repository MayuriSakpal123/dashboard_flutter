import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'household_list_screen.dart';

class PieChartScreen extends StatefulWidget {
  const PieChartScreen({super.key});

  @override
  State<PieChartScreen> createState() => _PieChartScreenState();
}

class _PieChartScreenState extends State<PieChartScreen> {
  int? touchedIndex;

  final List<Map<String, dynamic>> tribeData = [
    {
      "name": "Tribe A",
      "count": 40.0,
      "color": Colors.blue,
    },
    {
      "name": "Tribe B",
      "count": 30.0,
      "color": Colors.green,
    },
    {
      "name": "Tribe C",
      "count": 25.0,
      "color": Colors.orange,
    },
    {
      "name": "Tribe D",
      "count": 25.0,
      "color": Colors.red,
    },
    {
      "name": "Tribe E",
      "count": 25.0,
      "color": Colors.pink,
    },
  ];

  // TODO: Replace this with your real household data source (API/DB).
  // Currently this generates dummy rows equal to the tribe's count so the
  // table + filters have something realistic to show.
  List<Map<String, dynamic>> _dummyHouseholdsFor(Map<String, dynamic> tribe) {
    final int count = (tribe["count"] as double).toInt();

    const districts = ["Pune", "Nagpur", "Ahmedabad"];
    const talukasByDistrict = {
      "Pune": ["Haveli", "Mulshi"],
      "Nagpur": ["Nagpur Rural", "Nagpur Urban"],
      "Ahmedabad": ["Daskroi", "Sanand"],
    };
    const genders = ["Male", "Female"];

    return List.generate(count, (i) {
      final district = districts[i % districts.length];
      final talukas = talukasByDistrict[district]!;
      final taluka = talukas[i % talukas.length];
      final surveyDate = DateTime.now().subtract(Duration(days: i * 3));

      return {
        "slNo": i + 1,
        "headName": "Head ${i + 1} (${tribe["name"]})",
        "village":
        "Village ${tribe["name"][tribe["name"].length - 1]}${(i % 3) + 1}",
        "members": 2 + (i % 4),
        "district": district,
        "taluka": taluka,
        "gender": genders[i % genders.length],
        "surveyDate": surveyDate,
      };
    });
  }

  void _openHouseholdList(Map<String, dynamic> tribe) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => HouseholdListScreen(
          tribeName: tribe["name"],
          tribeColor: tribe["color"],
          households: _dummyHouseholdsFor(tribe),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double total = tribeData.fold(
      0,
          (sum, item) => sum + item["count"],
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Households by Tribe"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              "Total Households : ${total.toInt()}",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: PieChart(
                PieChartData(
                  centerSpaceRadius: 45,
                  sectionsSpace: 3,
                  pieTouchData: PieTouchData(
                    touchCallback: (FlTouchEvent event, pieTouchResponse) {
                      if (pieTouchResponse == null ||
                          pieTouchResponse.touchedSection == null) {
                        return;
                      }

                      final index =
                          pieTouchResponse.touchedSection!.touchedSectionIndex;

                      if (index < 0 || index >= tribeData.length) return;

                      setState(() => touchedIndex = index);

                      if (event is FlTapUpEvent || event is FlTapDownEvent) {
                        _openHouseholdList(tribeData[index]);
                      }
                    },
                  ),
                  sections: tribeData.asMap().entries.map((entry) {
                    final index = entry.key;
                    final item = entry.value;
                    final isTouched = index == touchedIndex;

                    return PieChartSectionData(
                      value: item["count"],
                      title: item["count"].toInt().toString(),
                      color: item["color"],
                      radius: isTouched ? 90 : 80,
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 20,
              runSpacing: 10,
              children: tribeData.map((item) {
                return GestureDetector(
                  onTap: () => _openHouseholdList(item),
                  child: _Legend(
                    color: item["color"],
                    text: item["name"],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  final Color color;
  final String text;

  const _Legend({
    required this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 15,
          width: 15,
          color: color,
        ),
        const SizedBox(width: 6),
        Text(text),
      ],
    );
  }
}
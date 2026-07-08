import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class PieChartScreen extends StatefulWidget {
  const PieChartScreen({super.key});

  @override
  State<PieChartScreen> createState() => _PieChartScreenState();
}

class _PieChartScreenState extends State<PieChartScreen> {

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
      "name": "Tribe D",
      "count": 25.0,
      "color": Colors.pink,
    },
  ];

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

                  sections: tribeData.map((item) {
                    return PieChartSectionData(
                      value: item["count"],
                      title: item["count"].toInt().toString(),
                      color: item["color"],
                      radius: 80,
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
                return _Legend(
                  color: item["color"],
                  text: item["name"],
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
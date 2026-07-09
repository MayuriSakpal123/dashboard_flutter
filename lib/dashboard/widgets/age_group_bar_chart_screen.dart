import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class AgeGroupBarChartScreen extends StatelessWidget {
const AgeGroupBarChartScreen({super.key});

@override
Widget build(BuildContext context) {
final List<Map<String, dynamic>> ageData = [
{
"age": "0-5",
"count": 20,
"color": Colors.blue,
},
{
"age": "5-17",
"count": 40,
"color": Colors.green,
},
{
"age": "18-59",
"count": 30,
"color": Colors.orange,
},
{
"age": "60+",
"count": 10,
"color": Colors.red,
},
];

return Scaffold(
appBar: AppBar(
title: const Text("Age Group Distribution"),
backgroundColor: Colors.blue,
),
body: SingleChildScrollView(
padding: const EdgeInsets.all(20),
child: Column(
children: [
SizedBox(
height: 360,
child: BarChart(
BarChartData(
alignment: BarChartAlignment.spaceAround,
maxY: 50,

borderData: FlBorderData(show: false),

gridData: FlGridData(
show: true,
horizontalInterval: 10,
),

titlesData: FlTitlesData(
  leftTitles: AxisTitles(
    axisNameSize: 30,
    axisNameWidget: const Text(
      "Population",
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
    ),
    sideTitles: SideTitles(
      showTitles: true,
      reservedSize: 35,
      interval: 10,
    ),
  ),

rightTitles: const AxisTitles(
sideTitles: SideTitles(showTitles: false),
),

topTitles: const AxisTitles(
sideTitles: SideTitles(showTitles: false),
),

  bottomTitles: AxisTitles(
    axisNameSize: 30,
    axisNameWidget: const Padding(
      padding: EdgeInsets.only(top: 8),
      child: Text(
        "Years",
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    sideTitles: SideTitles(
      showTitles: true,
      reservedSize: 45,
      getTitlesWidget: (value, meta) {
        if (value.toInt() >= ageData.length) {
          return const SizedBox();
        }

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              ageData[value.toInt()]["age"],
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            const Text(
              "Years",
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey,
              ),
            ),
          ],
        );
      },
    ),
  ),
),

barGroups: List.generate(
ageData.length,
(index) => BarChartGroupData(
x: index,
barRods: [
BarChartRodData(
toY: ageData[index]["count"].toDouble(),
width: 24,
color: ageData[index]["color"],
borderRadius: BorderRadius.circular(8),
),
],
),
),
),
),
),

const SizedBox(height: 30),

Card(
elevation: 6,
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(15),
),
child: Padding(
padding: const EdgeInsets.all(18),
child: Column(
children: [

Row(
mainAxisAlignment: MainAxisAlignment.center,
children: const [
Icon(
Icons.bar_chart,
color: Colors.blue,
),
SizedBox(width: 8),
Text(
"Age Group Summary",
style: TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
),
),
],
),

const SizedBox(height: 18),

Wrap(
spacing: 12,
runSpacing: 12,
alignment: WrapAlignment.center,
children: ageData.map((item) {
  return Container(
    width: 145,
    padding: const EdgeInsets.symmetric(
      horizontal: 10,
      vertical: 10,
    ),
    decoration: BoxDecoration(
      color: (item["color"] as Color).withOpacity(0.10),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        color: item["color"],
      ),
    ),
    child: Column(
      children: [
        CircleAvatar(
          radius: 9,
          backgroundColor: item["color"],
        ),
        const SizedBox(height: 8),
        Text(
          "${item["age"]} Years",
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          "${item["count"]} People",
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: item["color"],
          ),
        ),
      ],
    ),
  );
}).toList(),
),
],
),
),
),
],
),
),
);
}
}

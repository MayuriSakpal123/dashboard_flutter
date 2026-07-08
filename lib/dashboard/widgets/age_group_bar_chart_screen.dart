import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class AgeGroupBarChartScreen extends StatelessWidget {
  const AgeGroupBarChartScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final List<Map<String, dynamic>> ageData = [
      {"age": "0-5", "count": 20},
      {"age": "5-17", "count": 40},
      {"age": "18-59", "count": 30},
      {"age": "60+", "count": 10},
    ];


    return Scaffold(

      appBar: AppBar(
        title: const Text("Age Group Distribution"),
        backgroundColor: Colors.blue,
      ),


      body: Padding(
        padding: const EdgeInsets.all(20),

        child: SizedBox(
          height: 320,

          child: BarChart(

            BarChartData(

              alignment: BarChartAlignment.spaceAround,

              maxY: 50,


              titlesData: FlTitlesData(

                leftTitles: AxisTitles(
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
                  sideTitles: SideTitles(
                    showTitles: true,

                    getTitlesWidget: (value, meta) {

                      return Padding(
                        padding: const EdgeInsets.only(top: 8),

                        child: Text(
                          ageData[value.toInt()]["age"],
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      );
                    },
                  ),
                ),

              ),


              borderData: FlBorderData(
                show: false,
              ),


              gridData: FlGridData(
                show: true,
                horizontalInterval: 10,
              ),


              barGroups: List.generate(

                ageData.length,

                    (index) => BarChartGroupData(

                  x: index,

                  barsSpace: 25,

                  barRods: [

                    BarChartRodData(

                      toY: ageData[index]["count"].toDouble(),

                      width: 22,

                      color: Colors.blue,

                      borderRadius: BorderRadius.circular(8),

                    ),

                  ],

                ),
              ),

            ),

          ),
        ),
      ),
    );
  }
}
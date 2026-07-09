import 'package:flutter/material.dart';
import 'pie_chart_screen.dart';
import 'age_group_bar_chart_screen.dart';
import 'key_health_indicator_screen.dart';
import 'village_summary_dialog.dart';
class ChartWidget extends StatelessWidget {
  const ChartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    double cardWidth = (MediaQuery.of(context).size.width - 40) / 2;

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          SizedBox(
            width: cardWidth,
            child: _buildChartCard(
              context,
              "HOUSEHOLDS BY TRIBE",
              Icons.pie_chart,
              Colors.blue,
            ),
          ),

          SizedBox(
            width: cardWidth,
            child: _buildChartCard(
              context,
              "AGE GROUP DISTRIBUTION",
              Icons.bar_chart,
              Colors.green,
            ),
          ),

          SizedBox(
            width: cardWidth,
            child: _buildChartCard(
              context,
              "Health Indicators",
              Icons.stacked_line_chart,
              Colors.orange,
            ),
          ),

          SizedBox(
            width: cardWidth,
            child: _buildChartCard(
              context,
              "Village Summary",
              Icons.summarize,
              Colors.red,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChartCard(
      BuildContext context,
      String title,
      IconData icon,
      Color color,
      ) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        if (title == "HOUSEHOLDS BY TRIBE") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const PieChartScreen(),
            ),
          );
        } else if (title == "AGE GROUP DISTRIBUTION") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AgeGroupBarChartScreen(),
            ),
          );
        } else if (title == "Health Indicators") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const KeyHealthIndicatorScreen(),
            ),
          );
        } else if (title == "Village Summary") {
          showDialog(
            context: context,
            builder: (context) => const VillageSummaryDialog(),
          );
        }
      },
      child: Container(
        height: 150,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 5,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  color: color,
                  size: 20,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),

            const Spacer(),

            Icon(
              icon,
              size: 45,
              color: color.withOpacity(0.5),
            ),

            const SizedBox(height: 8),

            Text(
              title == "HOUSEHOLDS BY TRIBE"
                  ? "Tap to View Pie Chart"
                  : title == "AGE GROUP DISTRIBUTION"
                  ? "Tap to View Bar Chart"
                  : title == "Key Health Indicators"
                  ? "Tap to View Health Indicators"
                  : "Chart will be displayed here",
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
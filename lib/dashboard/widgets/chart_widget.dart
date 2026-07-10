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
              Icons.equalizer,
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
              builder: (_) => const PieChartScreen(),
            ),
          );
        } else if (title == "AGE GROUP DISTRIBUTION") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AgeGroupBarChartScreen(),
            ),
          );
        } else if (title == "Health Indicators") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const KeyHealthIndicatorScreen(),
            ),
          );
        } else if (title == "Village Summary") {
          showDialog(
            context: context,
            builder: (_) => const VillageSummaryDialog(),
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
          crossAxisAlignment: CrossAxisAlignment.start,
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
                  ),
                ),
              ],
            ),

            const Spacer(),

            if (title == "Village Summary")
              const Center(
                child: SizedBox(
                  width: 100,
                  height: 45,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _MiniBar(1.0),
                      SizedBox(height: 4),
                      _MiniBar(0.80),
                      SizedBox(height: 4),
                      _MiniBar(0.70),
                    ],
                  ),
                ),
              )
            else
              Center(
                child: Icon(
                  icon,
                  size: 45,
                  color: color.withOpacity(0.5),
                ),
              ),
            const SizedBox(height: 10),

            Text(
              title == "HOUSEHOLDS BY TRIBE"
                  ? "Tap to View Pie Chart"
                  : title == "AGE GROUP DISTRIBUTION"
                  ? "Tap to View Bar Chart"
                  : title == "Health Indicators"
                  ? "Tap to View Health Indicators"
                  : "Tap to View Village Summary",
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

class _MiniBar extends StatelessWidget {
  final double value;

  const _MiniBar(this.value, {super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: LinearProgressIndicator(
        value: value,
        minHeight: 5,
        backgroundColor: const Color(0xFFEAF4FF),
        valueColor: const AlwaysStoppedAnimation<Color>(
          Color(0xFF2196F3),
        ),
      ),
    );
  }
}
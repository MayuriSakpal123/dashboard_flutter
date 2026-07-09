import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'village_summary_screen.dart';

class VillageSummaryDialog extends StatelessWidget {
  const VillageSummaryDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> villageData = [
      {
        "srNo": "1",
        "village": "Rampur",
        "households": "120",
        "male": "20",
        "female": "15",
      },
      {
        "srNo": "2",
        "village": "Shivapur",
        "households": "95",
        "male": "18",
        "female": "22",
      },
      {
        "srNo": "3",
        "village": "Ganeshwadi",
        "households": "85",
        "male": "25",
        "female": "20",
      },
      {
        "srNo": "4",
        "village": "Adivasi Pada",
        "households": "72",
        "male": "15",
        "female": "12",
      },
      {
        "srNo": "5",
        "village": "Navgaon",
        "households": "65",
        "male": "10",
        "female": "18",
      },
    ];

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.90,
        height: 450,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              color: Colors.blue,
              child: const Text(
                "HOUSEHOLDS BY VILLAGE / HAMLET (TOP 10)",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Tap on Chart",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(15),
                child: Column(
                  children: villageData.asMap().entries.map((entry) {
                    int index = entry.key;
                    var item = entry.value;

                    double value =
                        double.parse(item["households"]!) / 120;

                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => VillageSummaryScreen(
                              villageData: [villageData[index]],
                            ),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 120,
                              child: Text(
                                item["village"]!,
                                style: const TextStyle(
                                  fontSize: 16,
                                ),
                              ),
                            ),

                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: LinearProgressIndicator(
                                  value: value,
                                  minHeight: 22,
                                  backgroundColor: Colors.grey.shade300,
                                  color: Colors.blue,
                                ),
                              ),
                            ),

                            const SizedBox(width: 12),

                            SizedBox(
                              width: 40,
                              child: Text(
                                item["households"]!,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            const Divider(),

            Padding(
              padding: const EdgeInsets.all(10),
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Close"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
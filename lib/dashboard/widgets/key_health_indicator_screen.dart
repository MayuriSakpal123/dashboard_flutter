import 'package:flutter/material.dart';
import 'health_indicator_list_screen.dart';

class KeyHealthIndicatorScreen extends StatelessWidget {
  const KeyHealthIndicatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> healthData = [
      {
        "title": "BP",
        "subTitle": "(Blood Pressure)",
        "positiveCount": "120",
        "negativeCount": "980",
        "icon": Icons.monitor_heart,
        "color": Colors.redAccent,
      },
      {
        "title": "HB",
        "subTitle": "(Hemoglobin)",
        "positiveCount": "1046",
        "negativeCount": "2200",
        "icon": Icons.bloodtype_outlined,
        "color": Colors.red.shade700,
      },
      {
        "title": "PULSE RATE",
        "subTitle": "",
        "positiveCount": "45",
        "negativeCount": "1300",
        "icon": Icons.favorite_border,
        "color": Colors.pink,
      },
      {
        "title": "RBS",
        "subTitle": "(Random Blood Sugar)",
        "positiveCount": "250",
        "negativeCount": "2900",
        "icon": Icons.water_drop_outlined,
        "color": Colors.blueAccent,
      },
      {
        "title": "SPO2",
        "subTitle": "(Oxygen Saturation)",
        "positiveCount": "30",
        "negativeCount": "3100",
        "icon": Icons.air_outlined,
        "color": Colors.cyan,
      },
      {
        "title": "TEMPERATURE",
        "subTitle": "",
        "positiveCount": "60",
        "negativeCount": "3000",
        "icon": Icons.thermostat,
        "color": Colors.orange,
      },
      {
        "title": "LIPID PROFILE",
        "subTitle": "",
        "positiveCount": "410",
        "negativeCount": "1600",
        "icon": Icons.science,
        "color": Colors.brown,
      },
      {
        "title": "NCD",
        "subTitle": "(Non-Communicable Disease)",
        "positiveCount": "300",
        "negativeCount": "2500",
        "icon": Icons.medical_services,
        "color": Colors.indigo,
      },
      {
        "title": "SICKLE CELL",
        "subTitle": "",
        "positiveCount": "274",
        "negativeCount": "2986",
        "icon": Icons.biotech_outlined,
        "color": Colors.deepPurpleAccent,
      },
      {
        "title": "TB",
        "subTitle": "",
        "positiveCount": "315",
        "negativeCount": "3700",
        "icon": Icons.coronavirus,
        "color": Colors.green.shade700,
      },
      {
        "title": "DENTAL",
        "subTitle": "",
        "positiveCount": "180",
        "negativeCount": "1900",
        "icon": Icons.sentiment_satisfied_alt,
        "color": Colors.lightBlue,
      },
      {
        "title": "ENT SCREENING",
        "subTitle": "",
        "positiveCount": "90",
        "negativeCount": "1750",
        "icon": Icons.hearing,
        "color": Colors.amber,
      },
      {
        "title": "EYE",
        "subTitle": "",
        "positiveCount": "140",
        "negativeCount": "1600",
        "icon": Icons.remove_red_eye,
        "color": Colors.blueGrey,
      },
      {
        "title": "HIV STATUS",
        "subTitle": "",
        "positiveCount": "5",
        "negativeCount": "3200",
        "icon": Icons.health_and_safety,
        "color": Colors.red.shade900,
      },
      {
        "title": "MATERNAL",
        "subTitle": "",
        "positiveCount": "220",
        "negativeCount": "800",
        "icon": Icons.pregnant_woman,
        "color": Colors.pinkAccent,
      },
      {
        "title": "CHILD",
        "subTitle": "",
        "positiveCount": "310",
        "negativeCount": "1100",
        "icon": Icons.child_care,
        "color": Colors.lightGreen,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        centerTitle: true,
        title: const Text(
          "KEY HEALTH INDICATORS",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: healthData.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 1,
          mainAxisSpacing: 1,
          childAspectRatio: 0.78,
        ),
        itemBuilder: (context, index) {
          final item = healthData[index];

          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HealthIndicatorListScreen(
                    title: item["title"],
                  ),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                color: Colors.white,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      item["title"],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: item["color"],
                      ),
                    ),
                    Text(
                      item["subTitle"],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 10,
                        color: Colors.black54,
                      ),
                    ),
                    Icon(
                      item["icon"],
                      color: item["color"],
                      size: 28,
                    ),
                    // ---- Positive / Negative counts side-by-side ----
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.check_circle,
                              color: Colors.green,
                              size: 18,
                            ),
                            Text(
                              item["positiveCount"],
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.cancel,
                              color: Colors.red,
                              size: 18,
                            ),
                            Text(
                              item["negativeCount"],
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

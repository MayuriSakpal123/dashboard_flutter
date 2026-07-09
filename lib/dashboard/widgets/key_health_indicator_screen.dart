import 'package:flutter/material.dart';
import 'health_indicator_list_screen.dart';

class KeyHealthIndicatorScreen extends StatelessWidget {
  const KeyHealthIndicatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> healthData = [
      {
        "title": "ANEMIA",
        "subTitle": "(HB < 12 g/dl)",
        "value": "1046",
        "percent": "32.10%",
        "icon": Icons.bloodtype,
        "color": Colors.red,
      },
      {
        "title": "SICKLE CELL POSITIVE",
        "subTitle": "(Among Tested)",
        "value": "274",
        "percent": "8.41%",
        "icon": Icons.biotech,
        "color": Colors.deepPurple,
      },
      {
        "title": "HIGH BLOOD PRESSURE",
        "subTitle": "(Pre-Hypertension)",
        "value": "553",
        "percent": "16.98%",
        "icon": Icons.favorite,
        "color": Colors.deepOrange,
      },
      {
        "title": "HIGH RBS",
        "subTitle": "(≥ 200 mg/dl)",
        "value": "250",
        "percent": "7.67%",
        "icon": Icons.water_drop,
        "color": Colors.blue,
      },
      {
        "title": "TB SYMPTOMATIC",
        "subTitle": "",
        "value": "315",
        "percent": "7.78%",
        "icon": Icons.air,
        "color": Colors.green,
      },
      {
        "title": "REFERRED CASES",
        "subTitle": "",
        "value": "291",
        "percent": "7.18%",
        "icon": Icons.local_hospital,
        "color": Colors.teal,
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
          childAspectRatio: 0.70,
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
                padding: const EdgeInsets.all(8),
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
                      size: 36,
                    ),
                    Text(
                      item["value"],
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: item["color"],
                      ),
                    ),
                    Text(
                      item["percent"],
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: item["color"],
                      ),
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
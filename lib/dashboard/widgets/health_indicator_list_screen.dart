import 'package:flutter/material.dart';

class HealthIndicatorListScreen extends StatelessWidget {
  final String title;

  const HealthIndicatorListScreen({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> data = [
      {
        "name": "Rahul Patil",
        "age": "25",
        "village": "Rampur",
      },
      {
        "name": "Sneha More",
        "age": "32",
        "village": "Shivgaon",
      },
      {
        "name": "Amit Shinde",
        "age": "45",
        "village": "Karanje",
      },
      {
        "name": "Pooja Patil",
        "age": "28",
        "village": "Nandgaon",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.indigo,
      ),
      body: ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.person),
              ),
              title: Text(data[index]["name"]!),
              subtitle: Text(
                "Age : ${data[index]["age"]}   Village : ${data[index]["village"]}",
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
            ),
          );
        },
      ),
    );
  }
}
import 'package:flutter/material.dart';

class FilterWidget extends StatefulWidget {
  const FilterWidget({super.key});

  @override
  State<FilterWidget> createState() => _FilterWidgetState();
}

class _FilterWidgetState extends State<FilterWidget> {
  final TextEditingController dateController = TextEditingController();

  // ---------------- DUMMY DATA ----------------

  final List<String> states = ["All", "Maharashtra", "Gujarat"];

  final Map<String, List<String>> districts = {
    "Maharashtra": ["All", "Mumbai", "Pune", "Nagpur"],
    "Gujarat": ["All", "Ahmedabad", "Surat"],
  };

  final Map<String, List<String>> blocks = {
    "Mumbai": ["All", "Andheri", "Borivali"],
    "Pune": ["All", "Haveli", "Mulshi"],
    "Nagpur": ["All", "Nagpur Rural", "Nagpur Urban"],
    "Ahmedabad": ["All", "Daskroi", "Sanand"],
    "Surat": ["All", "Choryasi", "Olpad"],
  };

  final Map<String, List<String>> villages = {
    "Andheri": ["All", "Village A1", "Village A2"],
    "Borivali": ["All", "Village B1", "Village B2"],
    "Haveli": ["All", "Village H1", "Village H2"],
    "Mulshi": ["All", "Village M1", "Village M2"],
  };

  // ---------------- SELECTED VALUES ----------------

  String selectedState = "All";
  String selectedDistrict = "All";
  String selectedBlock = "All";
  String selectedVillage = "All";
  String selectedTribe = "All";
  bool isExpanded = false;
  // ---------------- DATE PICKER ----------------

  Future<void> _selectDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2023),
      lastDate: DateTime(2035),
    );

    if (pickedDate != null) {
      setState(() {
        dateController.text =
        "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
      });
    }
  }

  @override
  void dispose() {
    dateController.dispose();
    super.dispose();
  }

  // ---------------- DROPDOWN WIDGET ----------------

  Widget buildDropdown({
    required String label,
    required IconData icon,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      items: items
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      onChanged: onChanged,
    );
  }

  // ---------------- UI ----------------

  @override
  @override
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Filters",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: dateController,
              readOnly: true,
              onTap: () => _selectDate(context),
              decoration: InputDecoration(
                labelText: "Date of Survey",
                prefixIcon: const Icon(Icons.calendar_today),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 15),

            buildDropdown(
              label: "State",
              icon: Icons.location_city,
              value: selectedState,
              items: states,
              onChanged: (val) {
                setState(() {
                  selectedState = val!;
                  selectedDistrict = "All";
                  selectedBlock = "All";
                  selectedVillage = "All";
                });
              },
            ),

            const SizedBox(height: 15),

            buildDropdown(
              label: "District",
              icon: Icons.location_on,
              value: selectedDistrict,
              items: selectedState == "All"
                  ? ["All"]
                  : districts[selectedState] ?? ["All"],
              onChanged: (val) {
                setState(() {
                  selectedDistrict = val!;
                  selectedBlock = "All";
                  selectedVillage = "All";
                });
              },
            ),

            const SizedBox(height: 15),

            buildDropdown(
              label: "Block",
              icon: Icons.account_tree,
              value: selectedBlock,
              items: selectedDistrict == "All"
                  ? ["All"]
                  : blocks[selectedDistrict] ?? ["All"],
              onChanged: (val) {
                setState(() {
                  selectedBlock = val!;
                  selectedVillage = "All";
                });
              },
            ),

            const SizedBox(height: 15),

            buildDropdown(
              label: "Village",
              icon: Icons.home_work,
              value: selectedVillage,
              items: selectedBlock == "All"
                  ? ["All"]
                  : villages[selectedBlock] ?? ["All"],
              onChanged: (val) {
                setState(() {
                  selectedVillage = val!;
                });
              },
            ),

            const SizedBox(height: 15),

            buildDropdown(
              label: "Tribe",
              icon: Icons.groups,
              value: selectedTribe,
              items: const ["All", "Tribe A", "Tribe B"],
              onChanged: (val) {
                setState(() {
                  selectedTribe = val!;
                });
              },
            ),

            const SizedBox(height: 25),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        dateController.clear();
                        selectedState = "All";
                        selectedDistrict = "All";
                        selectedBlock = "All";
                        selectedVillage = "All";
                        selectedTribe = "All";
                      });
                    },
                    child: const Text("Reset"),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text("Apply"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
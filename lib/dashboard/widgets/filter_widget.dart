import 'package:flutter/material.dart';

class FilterWidget extends StatefulWidget {
  const FilterWidget({super.key});

  @override
  State<FilterWidget> createState() => _FilterWidgetState();
}

class _FilterWidgetState extends State<FilterWidget> {
  final TextEditingController dateController = TextEditingController();

  // ---------------- THEME COLORS ----------------

  static const Color primaryColor = Color(0xFF2563EB); // rich blue
  static const Color primaryLight = Color(0xFFEFF4FF);
  static const Color surfaceColor = Colors.white;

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

  // ---------------- DATE PICKER ----------------

  Future<void> _selectDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2023),
      lastDate: DateTime(2035),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: primaryColor),
          ),
          child: child!,
        );
      },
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

  // ---------------- SHARED INPUT DECORATION ----------------

  InputDecoration _decoration({
    required String label,
    required IconData icon,
  }) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(
        color: Colors.black54,
        fontWeight: FontWeight.w500,
      ),
      prefixIcon: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: primaryLight,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: primaryColor, size: 20),
      ),
      filled: true,
      fillColor: const Color(0xFFF7F9FC),
      contentPadding:
      const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.grey.shade200),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.grey.shade200),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: primaryColor, width: 1.6),
      ),
    );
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
      icon: const Icon(Icons.keyboard_arrow_down_rounded, color: primaryColor),
      borderRadius: BorderRadius.circular(14),
      dropdownColor: surfaceColor,
      style: const TextStyle(
        color: Colors.black87,
        fontSize: 15,
        fontWeight: FontWeight.w500,
      ),
      decoration: _decoration(label: label, icon: icon),
      items: items
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      onChanged: onChanged,
    );
  }

  // ---------------- SECTION CARD WRAPPER ----------------

  Widget _sectionCard({required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  // ---------------- UI ----------------

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: const BoxDecoration(
          color: Color(0xFFF3F5FA),
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Drag handle
              Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  width: 42,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              // Header
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2563EB), Color(0xFF4F8CFF)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: primaryColor.withOpacity(0.25),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.tune_rounded,
                          color: Colors.white, size: 22),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        "Filters",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded, color: Colors.white),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Location filters card
              _sectionCard(
                children: [
                  const Text(
                    "SURVEY DATE",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.black45,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: dateController,
                    readOnly: true,
                    onTap: () => _selectDate(context),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                    decoration: _decoration(
                      label: "Date of Survey",
                      icon: Icons.calendar_today_rounded,
                    ).copyWith(
                      suffixIcon: const Icon(Icons.arrow_drop_down_rounded,
                          color: primaryColor),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              _sectionCard(
                children: [
                  const Text(
                    "LOCATION",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.black45,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 8),

                  buildDropdown(
                    label: "State",
                    icon: Icons.location_city_rounded,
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
                  const SizedBox(height: 12),

                  buildDropdown(
                    label: "District",
                    icon: Icons.location_on_rounded,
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
                  const SizedBox(height: 12),

                  buildDropdown(
                    label: "Block",
                    icon: Icons.account_tree_rounded,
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
                  const SizedBox(height: 12),

                  buildDropdown(
                    label: "Village",
                    icon: Icons.home_work_rounded,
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
                ],
              ),

              const SizedBox(height: 14),

              _sectionCard(
                children: [
                  const Text(
                    "COMMUNITY",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.black45,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  buildDropdown(
                    label: "Tribe",
                    icon: Icons.groups_rounded,
                    value: selectedTribe,
                    items: const ["All", "Tribe A", "Tribe B"],
                    onChanged: (val) {
                      setState(() {
                        selectedTribe = val!;
                      });
                    },
                  ),
                ],
              ),

              const SizedBox(height: 22),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: BorderSide(color: Colors.grey.shade300, width: 1.4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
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
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.refresh_rounded,
                              size: 18, color: Colors.black54),
                          SizedBox(width: 6),
                          Text(
                            "Reset",
                            style: TextStyle(
                              color: Colors.black54,
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF2563EB), Color(0xFF4F8CFF)],
                        ),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: primaryColor.withOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.check_rounded,
                                size: 18, color: Colors.white),
                            SizedBox(width: 6),
                            Text(
                              "Apply",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
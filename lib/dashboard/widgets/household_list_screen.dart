import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class HouseholdListScreen extends StatefulWidget {
  final String tribeName;
  final Color tribeColor;
  final List<Map<String, dynamic>> households;

  const HouseholdListScreen({
    super.key,
    required this.tribeName,
    required this.tribeColor,
    required this.households,
  });

  @override
  State<HouseholdListScreen> createState() => _HouseholdListScreenState();
}

class _HouseholdListScreenState extends State<HouseholdListScreen> {
  final TextEditingController searchController = TextEditingController();

  String searchQuery = "";

  // ---------------- FILTER VALUES ----------------
  DateTime? selectedDate;
  String selectedDistrict = "All";
  String selectedTaluka = "All";
  String selectedVillage = "All";
  String selectedGender = "All";

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // ---------------- OPTIONS DERIVED FROM DATA ----------------

  List<String> get districtOptions {
    final list =
    widget.households.map((h) => h["district"].toString()).toSet().toList();
    list.sort();
    return ["All", ...list];
  }

  List<String> get talukaOptions {
    final filteredByDistrict = selectedDistrict == "All"
        ? widget.households
        : widget.households
        .where((h) => h["district"] == selectedDistrict)
        .toList();
    final list = filteredByDistrict
        .map((h) => h["taluka"].toString())
        .toSet()
        .toList();
    list.sort();
    return ["All", ...list];
  }

  List<String> get villageOptions {
    final filteredByTaluka = selectedTaluka == "All"
        ? widget.households
        : widget.households
        .where((h) => h["taluka"] == selectedTaluka)
        .toList();
    final list = filteredByTaluka
        .map((h) => h["village"].toString())
        .toSet()
        .toList();
    list.sort();
    return ["All", ...list];
  }

  static const genderOptions = ["All", "Male", "Female"];

  bool get hasActiveFilters =>
      selectedDate != null ||
          selectedDistrict != "All" ||
          selectedTaluka != "All" ||
          selectedVillage != "All" ||
          selectedGender != "All";

  // ---------------- FILTERING LOGIC ----------------

  List<Map<String, dynamic>> get filteredHouseholds {
    return widget.households.where((h) {
      final matchesSearch = searchQuery.isEmpty ||
          h["headName"]
              .toString()
              .toLowerCase()
              .contains(searchQuery.toLowerCase()) ||
          h["village"]
              .toString()
              .toLowerCase()
              .contains(searchQuery.toLowerCase());

      final matchesDate = selectedDate == null ||
          _isSameDay(h["surveyDate"] as DateTime, selectedDate!);

      final matchesDistrict =
          selectedDistrict == "All" || h["district"] == selectedDistrict;

      final matchesTaluka =
          selectedTaluka == "All" || h["taluka"] == selectedTaluka;

      final matchesVillage =
          selectedVillage == "All" || h["village"] == selectedVillage;

      final matchesGender =
          selectedGender == "All" || h["gender"] == selectedGender;

      return matchesSearch &&
          matchesDate &&
          matchesDistrict &&
          matchesTaluka &&
          matchesVillage &&
          matchesGender;
    }).toList();
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  void _resetFilters() {
    setState(() {
      selectedDate = null;
      selectedDistrict = "All";
      selectedTaluka = "All";
      selectedVillage = "All";
      selectedGender = "All";
    });
  }

  // ---------------- FILTER BOTTOM SHEET ----------------

  void _openFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        // StatefulBuilder lets the sheet update its own UI (e.g. taluka
        // options changing when district changes) without closing.
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Container(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Filters",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            setSheetState(() {
                              selectedDate = null;
                              selectedDistrict = "All";
                              selectedTaluka = "All";
                              selectedVillage = "All";
                              selectedGender = "All";
                            });
                            setState(() {});
                          },
                          child: const Text("Clear all"),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // ---- Survey Date ----
                    const Text("Survey Date",
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    InkWell(
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: selectedDate ?? DateTime.now(),
                          firstDate: DateTime(2023),
                          lastDate: DateTime(2035),
                        );
                        if (picked != null) {
                          setSheetState(() => selectedDate = picked);
                          setState(() {});
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.calendar_today_rounded,
                                size: 18, color: Colors.black54),
                            const SizedBox(width: 10),
                            Text(
                              selectedDate == null
                                  ? "Any date"
                                  : DateFormat('dd MMM yyyy')
                                  .format(selectedDate!),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // ---- District ----
                    _sheetDropdown(
                      label: "District",
                      value: selectedDistrict,
                      items: districtOptions,
                      onChanged: (val) {
                        setSheetState(() {
                          selectedDistrict = val!;
                          selectedTaluka = "All";
                          selectedVillage = "All";
                        });
                        setState(() {});
                      },
                    ),
                    const SizedBox(height: 16),

                    // ---- Taluka ----
                    _sheetDropdown(
                      label: "Taluka",
                      value: selectedTaluka,
                      items: talukaOptions,
                      onChanged: (val) {
                        setSheetState(() {
                          selectedTaluka = val!;
                          selectedVillage = "All";
                        });
                        setState(() {});
                      },
                    ),
                    const SizedBox(height: 16),

                    // ---- Village ----
                    _sheetDropdown(
                      label: "Village",
                      value: selectedVillage,
                      items: villageOptions,
                      onChanged: (val) {
                        setSheetState(() => selectedVillage = val!);
                        setState(() {});
                      },
                    ),
                    const SizedBox(height: 16),

                    // ---- Gender ----
                    _sheetDropdown(
                      label: "Gender",
                      value: selectedGender,
                      items: genderOptions,
                      onChanged: (val) {
                        setSheetState(() => selectedGender = val!);
                        setState(() {});
                      },
                    ),
                    const SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: widget.tribeColor,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          "Apply",
                          style: TextStyle(color: Colors.white, fontSize: 15),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _sheetDropdown({
    required String label,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          value: value,
          isExpanded: true,
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: Colors.grey.shade100,
            contentPadding:
            const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
          ),
          items:
          items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = filteredHouseholds;

    return Scaffold(
      appBar: AppBar(
        title: Text("${widget.tribeName} Households"),
        backgroundColor: widget.tribeColor,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "Total : ${widget.households.length} households",
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Export Excel Clicked"),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  icon: const Icon(Icons.file_download, size: 18),
                  label: const Text("Export Excel"),
                ),

                const SizedBox(width: 8),

                Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: widget.tribeColor.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: IconButton(
                        icon: Icon(
                          Icons.filter_alt_rounded,
                          color: widget.tribeColor,
                        ),
                        onPressed: _openFilterSheet,
                      ),
                    ),
                    if (hasActiveFilters)
                      Positioned(
                        top: -2,
                        right: -2,
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            color: Colors.redAccent,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),

          // ---------------- SEARCH BAR ----------------
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: searchController,
              onChanged: (val) {
                setState(() => searchQuery = val);
              },
              decoration: InputDecoration(
                hintText: "Search by name or village...",
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    searchController.clear();
                    setState(() => searchQuery = "");
                  },
                )
                    : null,
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding:
                const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // ---------------- ACTIVE FILTER CHIPS ----------------
          if (hasActiveFilters)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
              child: Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  if (selectedDate != null)
                    _filterChip(
                      DateFormat('dd MMM yyyy').format(selectedDate!),
                          () => setState(() => selectedDate = null),
                    ),
                  if (selectedDistrict != "All")
                    _filterChip(
                      selectedDistrict,
                          () => setState(() {
                        selectedDistrict = "All";
                        selectedTaluka = "All";
                        selectedVillage = "All";
                      }),
                    ),
                  if (selectedTaluka != "All")
                    _filterChip(
                      selectedTaluka,
                          () => setState(() {
                        selectedTaluka = "All";
                        selectedVillage = "All";
                      }),
                    ),
                  if (selectedVillage != "All")
                    _filterChip(
                      selectedVillage,
                          () => setState(() => selectedVillage = "All"),
                    ),
                  if (selectedGender != "All")
                    _filterChip(
                      selectedGender,
                          () => setState(() => selectedGender = "All"),
                    ),
                  ActionChip(
                    label: const Text("Reset all"),
                    onPressed: _resetFilters,
                  ),
                ],
              ),
            ),

          const SizedBox(height: 12),

          // ---------------- TABLE ----------------
          Expanded(
            child: filtered.isEmpty
                ? const Center(
              child: Text(
                "No households match your search/filter.",
                style: TextStyle(color: Colors.black54),
              ),
            )
                : SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SingleChildScrollView(
                child: DataTable(
                  headingRowColor: WidgetStateProperty.all(
                      widget.tribeColor.withOpacity(0.15)),
                  columns: const [
                    DataColumn(label: Text("Sl. No.")),
                    DataColumn(label: Text("Head of Household")),
                    DataColumn(label: Text("Village")),
                    DataColumn(label: Text("Taluka")),
                    DataColumn(label: Text("District")),
                    DataColumn(label: Text("Gender")),
                    DataColumn(label: Text("Members")),
                    DataColumn(label: Text("Survey Date")),
                  ],
                  rows: filtered.map((h) {
                    return DataRow(
                      cells: [
                        DataCell(Text(h["slNo"].toString())),
                        DataCell(Text(h["headName"])),
                        DataCell(Text(h["village"])),
                        DataCell(Text(h["taluka"])),
                        DataCell(Text(h["district"])),
                        DataCell(Text(h["gender"])),
                        DataCell(Text(h["members"].toString())),
                        DataCell(Text(DateFormat('dd MMM yyyy')
                            .format(h["surveyDate"] as DateTime))),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _filterChip(String label, VoidCallback onDeleted) {
    return Chip(
      label: Text(label, style: const TextStyle(fontSize: 12)),
      onDeleted: onDeleted,
      backgroundColor: widget.tribeColor.withOpacity(0.12),
      deleteIconColor: widget.tribeColor,
    );
  }
}
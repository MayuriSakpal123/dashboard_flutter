import 'package:flutter/material.dart';
import 'widgets/header_widget.dart';
import 'widgets/filter_widget.dart';
import 'widgets/summary_card_widget.dart';
import 'widgets/chart_widget.dart';
import 'widgets/menu_widget.dart';
import 'dart:ui';
import 'widgets/age_group_bar_chart_screen.dart';
import 'widgets/village_summary_dialog.dart';
import 'package:intl/intl.dart';
import 'widgets/line_chart_widget.dart';


class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      endDrawer: const Drawer(
        width: 330,
        child: SafeArea(
          child: FilterWidget(),
        ),
      ),

      body: SafeArea(
        child: Stack(
          children: [

            // Background Image
            Positioned.fill(
              child: Image.asset(
                "assets/images/health_bg.jpg", // तुझ्या image चा path
                fit: BoxFit.cover,
              ),
            ),

            // Blur Effect
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: 8,
                  sigmaY: 8,
                ),
                child: Container(
                  color: Colors.white.withOpacity(0.30),
                ),
              ),
            ),

            // Dashboard Content
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  children: [

                    // Header
                    const HeaderWidget(),

                    const SizedBox(height: 6),

                    // Menu
                    //const MenuWidget(),//

                    const SizedBox(height: 8),

                    // Filter Button

                    // Premium Filter Section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [


                                const SizedBox(height: 8),

                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.95),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: Colors.blue.shade100,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.15),
                                        blurRadius: 5,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.calendar_today_rounded,
                                        size: 16,
                                        color: Colors.blue,
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        DateFormat('dd MMM yyyy').format(DateTime.now()),
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Builder(
                            builder: (context) => GestureDetector(
                              onTap: () {
                                Scaffold.of(context).openEndDrawer();
                              },
                              child: Container(
                                height: 56,
                                width: 56,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xff1976D2),
                                      Color(0xff42A5F5),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.blue.withOpacity(0.35),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.filter_alt_rounded,
                                  color: Colors.white,
                                  size: 30,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Summary Cards
                    const SummaryCardWidget(),

                    const SizedBox(height: 12),

                    // Charts
                    const ChartWidget(),

                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
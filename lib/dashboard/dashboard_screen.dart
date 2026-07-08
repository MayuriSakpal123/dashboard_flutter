import 'package:flutter/material.dart';
import 'widgets/header_widget.dart';
import 'widgets/filter_widget.dart';
import 'widgets/summary_card_widget.dart';
import 'widgets/chart_widget.dart';
import 'widgets/menu_widget.dart';
import 'dart:ui';
import 'widgets/age_group_bar_chart_screen.dart';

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
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Builder(
                          builder: (context) => Material(
                            color: Colors.white,
                            elevation: 2,
                            borderRadius: BorderRadius.circular(10),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(10),
                              onTap: () {
                                Scaffold.of(context).openEndDrawer();
                              },
                              child: const Padding(
                                padding: EdgeInsets.all(10),
                                child: Icon(
                                  Icons.filter_alt,
                                  color: Colors.blue,
                                  size: 24,
                                ),
                              ),
                            ),
                          ),
                        ),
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
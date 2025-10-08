import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import '../../../../../theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
import 'package:united_accredited_company_manager_app/core/sharedDrawer/standard_navigation_drawer.dart';

import '../controllers/reports_controller.dart';
import '../widgets/reports_header_section.dart';
import '../widgets/key_metrics_section.dart';
import '../widgets/export_options_section.dart';

/// Professional Reports Screen for Manager App
/// Displays comprehensive metrics, summaries, and visual insights
class ReportsPage extends StatefulWidget {
  const ReportsPage({super.key});

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  final ReportsController _controller = Get.put(ReportsController());

  @override
  Widget build(BuildContext context) {
    final bool isArabic = Get.locale?.languageCode == 'ar';
    final TextDirection textDirection =
        isArabic ? TextDirection.rtl : TextDirection.ltr;
    final double padding = ResponsiveHelper.getResponsivePadding(context);

    return Directionality(
      textDirection: textDirection,
      child: Scaffold(
        appBar: _buildAppBar(),
        drawer: const StandardNavigationDrawer(currentRoute: 'reports'),
        body: RefreshIndicator(
          onRefresh: () => _controller.refreshReports(),
          child: SingleChildScrollView(
            padding: EdgeInsets.all(padding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Section with date range and filters
                const ReportsHeaderSection(),
                SizedBox(height: padding),
                // show vehicles-tasks-employess 


                // Key Metrics Cards
                const KeyMetricsSection(),
                SizedBox(height: padding),

                // Export Options
                const ExportOptionsSection(),
                SizedBox(height: padding * 2), // Extra space at bottom
              ],
            ),
          ),
        ),
        //floatingActionButton: _buildFloatingActionButton(),
      ),
    );
  }

  /// Builds the app bar with professional styling
  AppBar _buildAppBar() {
    return AppBar(
     backgroundColor: const Color(0xFF2196F3),
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          
     title: const Text(
            'التقارير',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontFamily: 'Cairo',
            ),
          ),
      centerTitle: true,
      actions: [
        Icon(Icons.notifications_outlined, color: Colors.white),
       
        ],
    );
  }
}

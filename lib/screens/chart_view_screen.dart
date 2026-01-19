import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oee_dashboard/constants/colors.dart';
import 'package:oee_dashboard/constants/strings.dart';
import 'package:oee_dashboard/models/oee_data_model.dart';
import 'package:oee_dashboard/services/oee_service.dart';
import 'package:oee_dashboard/widgets/aggregated_table_widget.dart';
import 'package:oee_dashboard/widgets/line_chart_widget.dart';
import 'package:oee_dashboard/widgets/metric_card_widget.dart';
import 'package:oee_dashboard/screens/table_view_screen.dart';

class ChartViewScreen extends StatelessWidget {
  const ChartViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final OEEService service = Get.find();

    return Obx(() {
      final data = service.data.value;
      
      return SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Metric Cards Row
              Row(
                children: [
                   MetricCardWidget(
                     label: AppStrings.metricAE, 
                     value: data.ae, 
                     isSelected: service.selectedMetric.value == AppStrings.metricAE,
                     onTap: () => service.selectedMetric.value = AppStrings.metricAE,
                   ),
                   MetricCardWidget(
                     label: AppStrings.metricPE, 
                     value: data.pe, 
                     isSelected: service.selectedMetric.value == AppStrings.metricPE,
                     onTap: () => service.selectedMetric.value = AppStrings.metricPE,
                   ),
                   MetricCardWidget(
                     label: AppStrings.metricQE, 
                     value: data.qe, 
                     isSelected: service.selectedMetric.value == AppStrings.metricQE,
                     onTap: () => service.selectedMetric.value = AppStrings.metricQE,
                   ),
                ],
              ),
              const SizedBox(height: 16),
              
              // 2. Line Chart Container
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF151921),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white12),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Day Selector removed as per request
                    // SingleChildScrollView(
                    //   scrollDirection: Axis.horizontal,
                    //   child: Row(
                    //      children: [
                    //        _buildDayTab("Day", false),
                    //        _buildDayTab("Day 1", false),
                    //        _buildDayTab("Day 2", true), // Selected
                    //        _buildDayTab("Day 3", false),
                    //      ],
                    //   ),
                    // ),
                    const SizedBox(height: 16),
                    LineChartWidget(data: data.dailyData),
                     const SizedBox(height: 8),
                    // Legend/X-Axis Labels are handled in chart widget
                  ],
                ),
              ),
              
              const SizedBox(height: 16),
              
              // 3. Action Buttons
              OutlinedButton(
                onPressed: () {
                  Get.defaultDialog(
                    title: "Report Action",
                    middleText: "Choose an action for the report",
                    textCancel: "View",
                    textConfirm: "Export",
                    confirmTextColor: Colors.white,
                    onCancel: () {
                      Get.back(); // Close dialog
                      Get.snackbar(
                        "View Report",
                        "Opening report preview...",
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: const Color(0xFF38BDF8),
                        colorText: Colors.white,
                        margin: const EdgeInsets.all(16),
                      );
                    },
                    onConfirm: () {
                      Get.back(); // Close dialog
                      Get.snackbar(
                        "Report Exported",
                        "The report has been successfully exported.",
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: AppColors.accentGreen,
                        colorText: Colors.white,
                        margin: const EdgeInsets.all(16),
                      );
                    },
                    buttonColor: AppColors.accentGreen,
                    cancelTextColor: AppColors.accentGreen,
                    backgroundColor: AppColors.metricCardBackground,
                    titleStyle: const TextStyle(color: AppColors.textWhite),
                    middleTextStyle: const TextStyle(color: AppColors.textLightGray),
                  );
                }, 
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white24),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text(AppStrings.viewExportReport, style: TextStyle(color: AppColors.textWhite, fontWeight: FontWeight.bold))
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () {
                  Get.dialog(const TableViewScreen());
                }, 
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white24),
                   padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text(AppStrings.tabularDay, style: TextStyle(color: AppColors.textWhite, fontWeight: FontWeight.bold))
              ),
              
              const SizedBox(height: 24),
              
              // 4. Aggregated Table (Bottom)
              AggregatedTableWidget(data: data.aggregatedData),
              const SizedBox(height: 24),
            ],
          ),
        ),
      );
    });
  }
  
  Widget _buildDayTab(String text, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF38BDF8) : Colors.transparent, // Blue for selection
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isSelected ? Colors.transparent : Colors.white12),
      ),
      child: Text(
        text, 
        style: TextStyle(
          color: isSelected ? Colors.white : AppColors.textLightGray, 
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal
        )
      ),
    );
  }
}

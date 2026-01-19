import 'package:flutter/material.dart';
import 'package:oee_dashboard/constants/colors.dart';
import 'package:oee_dashboard/models/table_row_model.dart';
import 'package:oee_dashboard/constants/strings.dart';

class OEETableWidget extends StatelessWidget {
  final List<TableRowModel> data;

  const OEETableWidget({super.key, required this.data});

  Color _getColorForValue(double value) {
    if (value >= 75) return AppColors.accentGreen;
    if (value >= 60) return AppColors.indicatorOrange;
    return AppColors.indicatorRed;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.metricCardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        children: [
          // Header
         Container(
           padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.white12)),
            ),
           child: Row(
             children: const [
               Expanded(child: Center(child: Text(AppStrings.day, style: TextStyle(color: AppColors.textWhite, fontWeight: FontWeight.bold)))),
               Expanded(child: Center(child: Text(AppStrings.oee, style: TextStyle(color: AppColors.textWhite, fontWeight: FontWeight.bold)))),
               Expanded(child: Center(child: Text(AppStrings.metricAE, style: TextStyle(color: AppColors.textWhite, fontWeight: FontWeight.bold)))),
               Expanded(child: Center(child: Text(AppStrings.metricPE, style: TextStyle(color: AppColors.textWhite, fontWeight: FontWeight.bold)))),
               Expanded(child: Center(child: Text(AppStrings.metricQE, style: TextStyle(color: AppColors.textWhite, fontWeight: FontWeight.bold)))),
             ],
           ),
         ),
          // Rows
          ...data.map((row) {
            return Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
               decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.white12)),
              ),
              child: Row(
                children: [
                  Expanded(child: Center(child: Text(row.day, style: const TextStyle(color: AppColors.textWhite, fontWeight: FontWeight.bold)))),
                  Expanded(child: Center(child: Text("${row.oee}%", style: TextStyle(color: _getColorForValue(row.oee), fontWeight: FontWeight.bold)))),
                  Expanded(child: Center(child: Text("${row.ae}%", style: TextStyle(color: _getColorForValue(row.ae), fontWeight: FontWeight.bold)))),
                  Expanded(child: Center(child: Text("${row.pe}%", style: TextStyle(color: _getColorForValue(row.pe), fontWeight: FontWeight.bold)))),
                  Expanded(child: Center(child: Text("${row.qe}%", style: TextStyle(color: _getColorForValue(row.qe), fontWeight: FontWeight.bold)))),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}

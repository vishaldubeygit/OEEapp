import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oee_dashboard/constants/colors.dart';
import 'package:oee_dashboard/services/oee_service.dart';
import 'package:oee_dashboard/widgets/oee_table_widget.dart';

class TableViewScreen extends StatelessWidget {
  const TableViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final OEEService service = Get.find();
    
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.9,
          height: MediaQuery.of(context).size.height * 0.6,
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white24),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
               Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   const Text("Detailed Table", style: TextStyle(color: AppColors.textWhite, fontSize: 18, fontWeight: FontWeight.bold)),
                   IconButton(icon: const Icon(Icons.close, color: AppColors.textWhite), onPressed: () => Get.back()),
                 ],
               ),
               const SizedBox(height: 16),
               Expanded(
                 child: SingleChildScrollView(
                   child: Obx(() => OEETableWidget(data: service.data.value.aggregatedData)),
                 ),
               )
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:oee_dashboard/models/table_row_model.dart';
import 'package:oee_dashboard/constants/strings.dart';

class OEEDataModel {
  final DateTime timestamp;
  final String oeeName;
  final String shiftName;
  final String machineId;
  final double currentOee;
  final double ae;
  final double pe;
  final double qe;
  final List<TableRowModel> dailyData;
  final List<TableRowModel> aggregatedData;

  OEEDataModel({
    required this.timestamp,
    required this.oeeName,
    required this.shiftName,
    required this.machineId,
    required this.currentOee,
    required this.ae,
    required this.pe,
    required this.qe,
    required this.dailyData,
    required this.aggregatedData,
  });

  factory OEEDataModel.fromJson(Map<String, dynamic> json) {
    var dailyList = json['dailyData'] as List? ?? [];
    List<TableRowModel> daily = dailyList.map((i) => TableRowModel.fromJson(i)).toList();

    var aggList = json['aggregatedData'] as List? ?? [];
    List<TableRowModel> agg = aggList.map((i) => TableRowModel.fromJson(i)).toList();

    return OEEDataModel(
      timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
      oeeName: json['oeeName'] ?? '',
      shiftName: json['shiftName'] ?? '',
      machineId: json['machineId'] ?? '',
      currentOee: (json['currentOee'] as num?)?.toDouble() ?? 0.0,
      ae: (json['ae'] as num?)?.toDouble() ?? 0.0,
      pe: (json['pe'] as num?)?.toDouble() ?? 0.0,
      qe: (json['qe'] as num?)?.toDouble() ?? 0.0,
      dailyData: daily,
      aggregatedData: agg,
    );
  }

  // Mock Factory
  static OEEDataModel mock() {
    List<TableRowModel> daily = [
      TableRowModel(day: "Day 1", oee: 65.3, ae: 75.3, pe: 65.3, qe: 55.3),
      TableRowModel(day: "Day 2", oee: 45.3, ae: 45.3, pe: 45.3, qe: 55.3), // Lowered for deviation
      TableRowModel(day: "Day 3", oee: 55.3, ae: 65.3, pe: 65.3, qe: 45.3),
    ];
    
    // Aggregated row
    List<TableRowModel> agg = [
       TableRowModel(day: "Agg.", oee: 55.3, ae: 75.3, pe: 45.3, qe: 45.3),
    ];

    return OEEDataModel(
      timestamp: DateTime.now(),
      oeeName: AppStrings.partialOEE,
      shiftName: AppStrings.shift1,
      machineId: AppStrings.m11,
      currentOee: 75.2,
      ae: 75.2,
      pe: 75.2,
      qe: 75.2,
      dailyData: daily,
      aggregatedData: [...daily, ...agg], // For the bottom table
    );
  }
}

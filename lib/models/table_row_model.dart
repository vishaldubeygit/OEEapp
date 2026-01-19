import 'package:flutter/material.dart';

class TableRowModel {
  final String day;
  final double oee;
  final double ae;
  final double pe;
  final double qe;

  TableRowModel({
    required this.day,
    required this.oee,
    required this.ae,
    required this.pe,
    required this.qe,
  });

  factory TableRowModel.fromJson(Map<String, dynamic> json) {
    return TableRowModel(
      day: json['day'] ?? '',
      oee: (json['oee'] as num?)?.toDouble() ?? 0.0,
      ae: (json['ae'] as num?)?.toDouble() ?? 0.0,
      pe: (json['pe'] as num?)?.toDouble() ?? 0.0,
      qe: (json['qe'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

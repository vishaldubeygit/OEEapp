import 'package:flutter/material.dart';
import 'package:oee_dashboard/widgets/oee_table_widget.dart';
import 'package:oee_dashboard/models/table_row_model.dart';

class AggregatedTableWidget extends StatelessWidget {
  final List<TableRowModel> data;

  const AggregatedTableWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    // Reusing the same styling as OEETableWidget for consistency
    return OEETableWidget(data: data);
  }
}

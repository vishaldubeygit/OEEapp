import 'package:flutter/material.dart';
import 'package:oee_dashboard/constants/colors.dart';

class MetricCardWidget extends StatelessWidget {
  final String label;
  final double value;
  final bool isSelected;
  final VoidCallback? onTap;

  const MetricCardWidget({
    super.key,
    required this.label,
    required this.value,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: isSelected 
             ? BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                gradient: const LinearGradient(
                  colors: [AppColors.highlightCyan, Colors.transparent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              )
             : BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.white12),
              ),
          padding: const EdgeInsets.all(1.5), // Simulate border width if selected
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: AppColors.metricCardBackground,
              borderRadius: BorderRadius.circular(7), // Inner radius
            ),
            child: Column(
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: AppColors.textWhite,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "${value.toStringAsFixed(1)}%",
                  style: const TextStyle(
                    color: AppColors.textWhite,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

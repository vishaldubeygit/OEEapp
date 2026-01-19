import 'package:flutter/material.dart';
import 'package:oee_dashboard/constants/colors.dart';
import 'package:oee_dashboard/constants/strings.dart';

class BottomNavigationWidget extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavigationWidget({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: SafeArea( // Ensure it respects bottom safe area
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildNavItem(context, 0, Icons.home_filled, AppStrings.navHome),
            _buildNavItem(context, 1, Icons.build_outlined, AppStrings.navSupport),
            _buildNavItem(context, 2, Icons.shopping_cart_outlined, AppStrings.navShop),
            _buildNavItem(context, 3, Icons.auto_awesome, AppStrings.navAI),
            _buildNavItem(context, 4, Icons.dns_outlined, AppStrings.navMiotPro),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, int index, IconData icon, String label) {
    final isSelected = currentIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      child: Container(
        decoration: isSelected 
           ? BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: const LinearGradient(
                colors: [AppColors.highlightCyan, Colors.transparent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            )
           : null,
        padding: const EdgeInsets.all(1.5), // Simulate border width if selected
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.background, // Match background to hide inner part
            borderRadius: BorderRadius.circular(11),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: isSelected ? AppColors.textWhite : AppColors.textLightGray,
                size: 24,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? AppColors.textWhite : AppColors.textLightGray,
                  fontSize: 10,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

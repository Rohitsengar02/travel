import 'dart:ui';
import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    // Colors
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark 
        ? const Color(0xFF1E293B).withOpacity(0.9) 
        : Colors.white.withOpacity(0.9);
    final selectedColor = Theme.of(context).primaryColor;
    final unselectedColor = isDark ? Colors.grey[500] : Colors.grey[400];

    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        margin: const EdgeInsets.only(left: 20, right: 20, bottom: 24),
        height: 70,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(35),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(35),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              color: backgroundColor,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildNavItem(Icons.home_rounded, 0, selectedColor, unselectedColor!),
                  _buildNavItem(Icons.people_alt_rounded, 1, selectedColor, unselectedColor),
                  
                  // Special Community Pill
                  GestureDetector(
                    onTap: () => onItemSelected(2),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: selectedIndex == 2 
                            ? selectedColor.withOpacity(0.1) 
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                        border: selectedIndex == 2 
                            ? Border.all(color: selectedColor.withOpacity(0.5))
                            : Border.all(color: Colors.transparent),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.smart_display_outlined,
                            color: selectedIndex == 2 ? selectedColor : unselectedColor,
                            size: 24,
                          ),
                          if (selectedIndex == 2) ...[
                            const SizedBox(width: 8),
                            Text(
                              "Reels",
                              style: TextStyle(
                                color: selectedColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ]
                        ],
                      ),
                    ),
                  ),

                  _buildNavItem(Icons.fitness_center_rounded, 3, selectedColor, unselectedColor),
                  _buildNavItem(Icons.person_outline_rounded, 4, selectedColor, unselectedColor),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index, Color selectedColor, Color unselectedColor) {
    return GestureDetector(
      onTap: () => onItemSelected(index),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: index == selectedIndex ? selectedColor.withOpacity(0.1) : Colors.transparent,
        ),
        child: Icon(
          icon,
          color: index == selectedIndex ? selectedColor : unselectedColor,
          size: 24,
        ),
      ),
    );
  }
}

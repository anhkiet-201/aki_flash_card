import 'package:flutter/material.dart';
import 'package:stitch/core/theme/app_colors.dart';

class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final bool isDark;

  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isDark ? AppColors.studySurface : AppColors.surface;
    final unselectedItemColor = isDark ? AppColors.studySecondaryText : AppColors.secondaryText;
    final selectedItemColor = isDark ? AppColors.studyText : AppColors.primaryText;

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.studyButton : AppColors.inputBackground,
            width: 1,
          ),
        ),
      ),
      padding: const EdgeInsets.only(top: 8, bottom: 20), // Extra padding for safe area
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildItem(context, 0, Icons.bookmark_border, Icons.bookmark, 'Library', unselectedItemColor, selectedItemColor),
          _buildItem(context, 1, Icons.style_outlined, Icons.style, 'Study', unselectedItemColor, selectedItemColor),
          _buildItem(context, 2, Icons.add_box_outlined, Icons.add_box, 'Create', unselectedItemColor, selectedItemColor),
          _buildItem(context, 3, Icons.bar_chart_outlined, Icons.bar_chart, 'Stats', unselectedItemColor, selectedItemColor),
          _buildItem(context, 4, Icons.person_outline, Icons.person, 'Profile', unselectedItemColor, selectedItemColor),
        ],
      ),
    );
  }

  Widget _buildItem(
    BuildContext context,
    int index,
    IconData icon,
    IconData activeIcon,
    String label,
    Color unselectedColor,
    Color selectedColor,
  ) {
    final isSelected = currentIndex == index;
    final color = isSelected ? selectedColor : unselectedColor;

    return InkWell(
      onTap: () => onTap(index),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? activeIcon : icon,
              color: color,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w500,
                    fontSize: 10,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

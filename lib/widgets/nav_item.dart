import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class NavItem extends StatelessWidget {
  const NavItem({
    super.key,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    this.mainColor = AppColors.r0B8FAC,
  });

  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;
  final Color mainColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: isSelected ? mainColor : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          color: isSelected ? AppColors.white : AppColors.black,
          size: 24,
        ),
      ),
    );
  }
}
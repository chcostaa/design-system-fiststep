import 'package:flutter/material.dart';
import 'package:haras_manager/core/constants/colors.dart';

class BottomTabs extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomTabs({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      backgroundColor: AppColors.white,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.grey,
      elevation: 8,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Início',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.list),
          label: 'Serviços',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.pets),
          label: 'Animais',
        ),
      ],
    );
  }
}

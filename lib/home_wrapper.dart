import 'package:flutter/material.dart';
import 'package:designsystemsampleapp/DesignSystem/Components/Bottom Navigation Bar/Bottom Navigation Bar/bottom_navigation_bar.dart';
import 'package:designsystemsampleapp/DesignSystem/Components/Bottom Navigation Bar/Bottom Navigation Bar/bottom_navigation_bar_view_model.dart';
import 'dashboard_screen.dart';
import 'placeholder_screens.dart';

class HomeWrapper extends StatefulWidget {
  const HomeWrapper({super.key});

  @override
  State<HomeWrapper> createState() => _HomeWrapperState();
}

class _HomeWrapperState extends State<HomeWrapper> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const SearchScreen(),
    const FavoriteScreen(),
    const NotificationScreen(),
    const ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Definindo os itens da barra de navegação
    final List<BottomBarItem> items = [
      BottomBarItem(icon: Icons.home_outlined, label: ''),
      BottomBarItem(icon: Icons.search, label: ''),
      BottomBarItem(icon: Icons.favorite_border, label: ''),
      BottomBarItem(icon: Icons.notifications_none, label: ''),
      BottomBarItem(icon: Icons.person_outline, label: ''),
    ];

    // Criando o ViewModel para o CustomBottomNavigationBar
    final ActionBottomBarViewModel viewModel = ActionBottomBarViewModel(
      size: ActionBottomBarOptionSize.medium,
      style: ActionBottomNavigationBarStyle.primary,
      items: items,
      selectedIndex: _selectedIndex,
      onItemSelected: _onItemTapped,
    );

    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: CustomBottomNavigationBar.instantiate(viewModel: viewModel),
    );
  }
}

// Correção temporária no CustomBottomNavigationBar para usar a cor verde
// O componente original usa Colors.yellow e Colors.black.
// Para refletir o layout, vou corrigir o arquivo do componente.
// O componente CustomBottomNavigationBar será corrigido no próximo passo.

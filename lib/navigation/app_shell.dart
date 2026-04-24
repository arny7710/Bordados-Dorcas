import 'package:flutter/material.dart';
import '../screens/about_screen.dart';
import '../screens/email_screen.dart';
import '../screens/form_screen.dart';
import '../screens/home_screen.dart';
import '../theme/app_colors.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;

  void _goHome() => setState(() => _currentIndex = 0);
  void _goAbout() => setState(() => _currentIndex = 1);
  void _goForm() => setState(() => _currentIndex = 2);
  void _goEmail() => setState(() => _currentIndex = 3);

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      HomeScreen(
        onOpenAbout: _goAbout,
      ),
      AboutScreen(
        onBackHome: _goHome,
      ),
      FormScreen(
        onSuccessGoHome: _goHome,
      ),
      const EmailScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex == 1 ? 0 : _currentIndex > 1 ? _currentIndex - 1 : _currentIndex,
        onDestinationSelected: (index) {
          if (index == 0) {
            _goHome();
          } else if (index == 1) {
            _goForm();
          } else {
            _goEmail();
          }
        },
        backgroundColor: AppColors.white,
        indicatorColor: AppColors.gray,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(Icons.assignment),
            label: 'Formulario',
          ),
          NavigationDestination(
            icon: Icon(Icons.email_outlined),
            selectedIcon: Icon(Icons.email),
            label: 'Email',
          ),
        ],
      ),
    );
  }
}
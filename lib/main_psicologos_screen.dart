import 'package:flutter/material.dart';
import 'models/user_model.dart';
import 'citas_psicologos_screen.dart';
import 'estudiantes_psicologos_screen.dart';
import 'alertas_psicologos_screen.dart';
import 'calendario_psicologos_screen.dart';
import 'perfil_psicologos_screen.dart';

class MainPsicologosScreen extends StatefulWidget {
  final User user;
  const MainPsicologosScreen({super.key, required this.user});

  @override
  State<MainPsicologosScreen> createState() => _MainPsicologosScreenState();
}

class _MainPsicologosScreenState extends State<MainPsicologosScreen> {
  int _selectedIndex = 0;

  late List<Widget> _widgetOptions;

  @override
  void initState() {
    super.initState();
    _widgetOptions = <Widget>[
      const CitasPsicologosScreen(),
      const EstudiantesPsicologosScreen(),
      const AlertasPsicologosScreen(),
      const CalendarioPsicologosScreen(),
      PerfilPsicologosScreen(user: widget.user),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF121212),
        ),
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(20),
        height: 80,
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(40),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              spreadRadius: 1,
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavItem(
              icon: Icons.calendar_today,
              label: 'Citas',
              isSelected: _selectedIndex == 0,
              onTap: () => _onItemTapped(0),
            ),
            _buildNavItem(
              icon: Icons.people,
              label: 'Estudiantes',
              isSelected: _selectedIndex == 1,
              onTap: () => _onItemTapped(1),
            ),
            _buildNavItem(
              icon: Icons.notifications,
              label: 'Alertas',
              isSelected: _selectedIndex == 2,
              onTap: () => _onItemTapped(2),
            ),
            _buildNavItem(
              icon: Icons.calendar_month,
              label: 'Calendario',
              isSelected: _selectedIndex == 3,
              onTap: () => _onItemTapped(3),
            ),
            _buildNavItem(
              icon: Icons.person,
              label: 'Perfil',
              isSelected: _selectedIndex == 4,
              onTap: () => _onItemTapped(4),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF4A90E2).withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? const Color(0xFF4A90E2) : Colors.grey[600],
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? const Color(0xFF4A90E2) : Colors.grey[600],
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
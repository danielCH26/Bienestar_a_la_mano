import 'package:flutter/material.dart';
import 'models/user_model.dart';
import 'actividades_auxiliares_screen.dart';
import 'gestion_ayudas_screen.dart';
import 'solicitudes_estudiantes_screen.dart';
import 'perfil_auxiliares_screen.dart';

class MainAuxiliaresScreen extends StatefulWidget {
  final User user;
  const MainAuxiliaresScreen({super.key, required this.user});

  @override
  State<MainAuxiliaresScreen> createState() => _MainAuxiliaresScreenState();
}

class _MainAuxiliaresScreenState extends State<MainAuxiliaresScreen> {
  int _selectedIndex = 0;

  late List<Widget> _widgetOptions;

  @override
  void initState() {
    super.initState();
    _widgetOptions = <Widget>[
      const ActividadesAuxiliaresScreen(),
      const GestionAyudasScreen(),
      const SolicitudesEstudiantesScreen(),
      PerfilAuxiliaresScreen(user: widget.user),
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
      body: Center(child: _widgetOptions.elementAt(_selectedIndex)),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 10,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: BottomNavigationBar(
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.event),
                label: 'Actividades',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.attach_money),
                label: 'Ayudas',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.assignment),
                label: 'Solicitudes',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'Perfil',
              ),
            ],
            currentIndex: _selectedIndex,
            selectedItemColor: const Color(0xFF50C878),
            unselectedItemColor: Colors.grey,
            onTap: _onItemTapped,
            backgroundColor: Colors.transparent,
            type: BottomNavigationBarType.fixed,
            elevation: 0,
            selectedFontSize: 10,
            unselectedFontSize: 10,
          ),
        ),
      ),
    );
  }
}
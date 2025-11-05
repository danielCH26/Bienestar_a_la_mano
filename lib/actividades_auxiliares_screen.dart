import 'package:flutter/material.dart';

class ActividadesAuxiliaresScreen extends StatefulWidget {
  const ActividadesAuxiliaresScreen({super.key});

  @override
  State<ActividadesAuxiliaresScreen> createState() => _ActividadesAuxiliaresScreenState();
}

class _ActividadesAuxiliaresScreenState extends State<ActividadesAuxiliaresScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E1E1E),
        elevation: 0,
        title: const Text(
          'Actividades',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              // Filtrar actividades
            },
            icon: const Icon(Icons.filter_list, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        children: [
          // Botón de nueva actividad
          Container(
            margin: const EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/nueva_actividad');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4A90E2),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add, color: Colors.white),
                  SizedBox(width: 8),
                  Text(
                    'Nueva Actividad',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Lista de actividades
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: 5, // Ejemplo de actividades
              itemBuilder: (context, index) {
                return _buildActivityCard(index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityCard(int index) {
    final actividades = [
      {
        'titulo': 'Taller de Manejo del Estrés',
        'fecha': '15 Nov 2024',
        'hora': '3:00 PM',
        'cupos': '25/30',
        'estado': 'Activa',
        'color': const Color(0xFF4A90E2),
      },
      {
        'titulo': 'Charla sobre Bienestar Emocional',
        'fecha': '18 Nov 2024',
        'hora': '10:00 AM',
        'cupos': '15/20',
        'estado': 'Activa',
        'color': const Color(0xFF50C878),
      },
      {
        'titulo': 'Workshop de Hábitos Saludables',
        'fecha': '20 Nov 2024',
        'hora': '2:00 PM',
        'cupos': '30/30',
        'estado': 'Completa',
        'color': const Color(0xFFFFA500),
      },
      {
        'titulo': 'Sesión de Meditación Guiada',
        'fecha': '22 Nov 2024',
        'hora': '4:00 PM',
        'cupos': '18/25',
        'estado': 'Activa',
        'color': const Color(0xFF9B59B6),
      },
      {
        'titulo': 'Taller de Relaciones Interpersonales',
        'fecha': '25 Nov 2024',
        'hora': '11:00 AM',
        'cupos': '12/15',
        'estado': 'Activa',
        'color': const Color(0xFFE74C3C),
      },
    ];

    final actividad = actividades[index];
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  actividad['titulo'] as String,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: actividad['estado'] == 'Activa' 
                    ? Colors.green.withOpacity(0.2)
                    : Colors.orange.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  actividad['estado'] as String,
                  style: TextStyle(
                    fontSize: 12,
                    color: actividad['estado'] == 'Activa' 
                      ? Colors.green
                      : Colors.orange,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.calendar_today, color: actividad['color'] as Color, size: 16),
              const SizedBox(width: 4),
              Text(
                actividad['fecha'] as String,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[400],
                ),
              ),
              const SizedBox(width: 16),
              Icon(Icons.access_time, color: actividad['color'] as Color, size: 16),
              const SizedBox(width: 4),
              Text(
                actividad['hora'] as String,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[400],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.people, color: actividad['color'] as Color, size: 16),
              const SizedBox(width: 4),
              Text(
                'Cupos: ${actividad['cupos']}',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[400],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/previsualizacion_actividad');
                },
                child: Text(
                  'Ver detalles',
                  style: TextStyle(
                    color: actividad['color'] as Color,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: () {
                  // Editar actividad
                },
                icon: Icon(Icons.edit, color: actividad['color'] as Color, size: 20),
              ),
              IconButton(
                onPressed: () {
                  // Eliminar actividad
                },
                icon: Icon(Icons.delete, color: Colors.red[400], size: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
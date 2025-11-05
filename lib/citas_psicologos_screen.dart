import 'package:flutter/material.dart';

class CitasPsicologosScreen extends StatefulWidget {
  const CitasPsicologosScreen({super.key});

  @override
  State<CitasPsicologosScreen> createState() => _CitasPsicologosScreenState();
}

class _CitasPsicologosScreenState extends State<CitasPsicologosScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E1E1E),
        elevation: 0,
        title: const Text(
          'Gestión de Citas',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF4A90E2),
          unselectedLabelColor: Colors.grey,
          indicatorColor: const Color(0xFF4A90E2),
          tabs: const [
            Tab(text: 'Pendientes'),
            Tab(text: 'Hoy'),
            Tab(text: 'Próximas'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildPendientesTab(),
          _buildHoyTab(),
          _buildProximasTab(),
        ],
      ),
    );
  }

  Widget _buildPendientesTab() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Filtros
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E2E2E),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.search, color: Colors.grey, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'Buscar estudiante...',
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF4A90E2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.filter_list, color: Colors.white, size: 20),
                      SizedBox(width: 4),
                      Text(
                        'Filtrar',
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Lista de citas pendientes
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                return _buildCitaCard(
                  nombreEstudiante: 'Juan Pérez',
                  programa: 'Ingeniería de Sistemas',
                  motivo: 'Ansiedad y estrés académico',
                  fecha: '2024-11-05',
                  hora: '10:00 AM',
                  estado: 'pendiente',
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHoyTab() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Resumen del día
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF4A90E2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildSummaryItem('Total', '8', Colors.white),
                _buildSummaryItem('Completadas', '3', Colors.green.shade300),
                _buildSummaryItem('Pendientes', '5', Colors.orange.shade300),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Lista de citas de hoy
          Expanded(
            child: ListView.builder(
              itemCount: 8,
              itemBuilder: (context, index) {
                return _buildCitaCard(
                  nombreEstudiante: 'María González',
                  programa: 'Psicología',
                  motivo: 'Depresión leve',
                  fecha: '2024-11-04',
                  hora: '${9 + index}:00 AM',
                  estado: index < 3 ? 'completada' : 'pendiente',
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProximasTab() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return _buildCitaCard(
            nombreEstudiante: 'Carlos Rodríguez',
            programa: 'Administración',
            motivo: 'Problemas de concentración',
            fecha: '2024-11-${(index % 30) + 5}',
            hora: '${10 + (index % 6)}:00 AM',
            estado: 'programada',
          );
        },
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: color.withOpacity(0.8),
          ),
        ),
      ],
    );
  }

  Widget _buildCitaCard({
    required String nombreEstudiante,
    required String programa,
    required String motivo,
    required String fecha,
    required String hora,
    required String estado,
  }) {
    Color estadoColor;
    String estadoText;
    
    switch (estado) {
      case 'completada':
        estadoColor = Colors.green;
        estadoText = 'Completada';
        break;
      case 'pendiente':
        estadoColor = Colors.orange;
        estadoText = 'Pendiente';
        break;
      case 'programada':
        estadoColor = Colors.blue;
        estadoText = 'Programada';
        break;
      default:
        estadoColor = Colors.grey;
        estadoText = 'Desconocido';
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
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
                  nombreEstudiante,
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
                  color: estadoColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  estadoText,
                  style: TextStyle(
                    fontSize: 12,
                    color: estadoColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.school, color: Colors.grey[400], size: 16),
              const SizedBox(width: 4),
              Text(
                programa,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[400],
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.description, color: Colors.grey[400], size: 16),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  motivo,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[400],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.calendar_today, color: Colors.grey[400], size: 16),
                  const SizedBox(width: 4),
                  Text(
                    fecha,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[400],
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.access_time, color: Colors.grey[400], size: 16),
                  const SizedBox(width: 4),
                  Text(
                    hora,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[400],
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (estado == 'pendiente')
                TextButton(
                  onPressed: () {
                    _showConfirmDialog(nombreEstudiante);
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  ),
                  child: const Text(
                    'Confirmar',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              const SizedBox(width: 8),
              TextButton(
                onPressed: () {
                  _showDetailsDialog(nombreEstudiante, programa, motivo, fecha, hora);
                },
                style: TextButton.styleFrom(
                  backgroundColor: const Color(0xFF4A90E2),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                child: const Text(
                  'Ver detalles',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showConfirmDialog(String nombreEstudiante) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: const Text(
          'Confirmar Cita',
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          '¿Confirmar cita con $nombreEstudiante?',
          style: const TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Cita con $nombreEstudiante confirmada'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );
  }

  void _showDetailsDialog(String nombre, String programa, String motivo, String fecha, String hora) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: Text(
          'Detalles de la cita - $nombre',
          style: const TextStyle(color: Colors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Programa: $programa', style: const TextStyle(color: Colors.white)),
            const SizedBox(height: 8),
            Text('Motivo: $motivo', style: const TextStyle(color: Colors.white)),
            const SizedBox(height: 8),
            Text('Fecha: $fecha', style: const TextStyle(color: Colors.white)),
            const SizedBox(height: 8),
            Text('Hora: $hora', style: const TextStyle(color: Colors.white)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }
}
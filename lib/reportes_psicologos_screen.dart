import 'package:flutter/material.dart';

class ReportesPsicologosScreen extends StatefulWidget {
  const ReportesPsicologosScreen({super.key});

  @override
  State<ReportesPsicologosScreen> createState() => _ReportesPsicologosScreenState();
}

class _ReportesPsicologosScreenState extends State<ReportesPsicologosScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Reportes',
          style: TextStyle(
            color: Color(0xFF2E3A59),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              setState(() {});
            },
            child: Container(
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF4A90E2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.calendar_today, color: Colors.white, size: 16),
                  SizedBox(width: 4),
                  Text(
                    'Este mes',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                  Icon(Icons.arrow_drop_down, color: Colors.white, size: 16),
                ],
              ),
            ),
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'Hoy', child: Text('Hoy')),
              const PopupMenuItem(value: 'Esta semana', child: Text('Esta semana')),
              const PopupMenuItem(value: 'Este mes', child: Text('Este mes')),
              const PopupMenuItem(value: 'Este semestre', child: Text('Este semestre')),
              const PopupMenuItem(value: 'Este año', child: Text('Este año')),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tarjetas de resumen
            _buildSummaryCards(),
            const SizedBox(height: 24),
            
            // Gráfico de citas
            _buildCitasChart(),
            const SizedBox(height: 24),
            
            // Motivos más frecuentes
            _buildMotivosFrecuentes(),
            const SizedBox(height: 24),
            
            // Estadísticas por programa
            _buildEstadisticasPorPrograma(),
            const SizedBox(height: 24),
            
            // Actividad reciente
            _buildActividadReciente(),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCards() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _buildSummaryCard('Total Citas', '156', const Color(0xFF4A90E2), Icons.calendar_today)),
            const SizedBox(width: 12),
            Expanded(child: _buildSummaryCard('Estudiantes', '89', const Color(0xFF50C878), Icons.people)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildSummaryCard('Completadas', '142', const Color(0xFF50C878), Icons.check_circle)),
            const SizedBox(width: 12),
            Expanded(child: _buildSummaryCard('Canceladas', '14', const Color(0xFFFF6B6B), Icons.cancel)),
          ],
        ),
      ],
    );
  }

  Widget _buildSummaryCard(String title, String value, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const Spacer(),
              Text(
                value,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCitasChart() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tendencia de Citas',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E3A59),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
            child: const Center(
              child: Text(
                'Gráfico de tendencia de citas\n(Implementación con gráfico real)',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMotivosFrecuentes() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Motivos más Frecuentes',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E3A59),
            ),
          ),
          const SizedBox(height: 16),
          _buildMotivoItem('Ansiedad académica', 45, const Color(0xFF4A90E2)),
          _buildMotivoItem('Estrés', 32, const Color(0xFF50C878)),
          _buildMotivoItem('Depresión', 28, const Color(0xFFFF6B6B)),
          _buildMotivoItem('Problemas de concentración', 22, const Color(0xFFFFA500)),
          _buildMotivoItem('Conflictos interpersonales', 18, const Color(0xFF9B59B6)),
        ],
      ),
    );
  }

  Widget _buildMotivoItem(String motivo, int cantidad, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                motivo,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                '$cantidad citas',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Container(
            height: 8,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(4),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: cantidad / 50, // Normalizado al máximo
              child: Container(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEstadisticasPorPrograma() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Estadísticas por Programa',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E3A59),
            ),
          ),
          const SizedBox(height: 16),
          _buildProgramaItem('Ingeniería de Sistemas', 35, const Color(0xFF4A90E2)),
          _buildProgramaItem('Psicología', 28, const Color(0xFF50C878)),
          _buildProgramaItem('Administración', 22, const Color(0xFFFF6B6B)),
          _buildProgramaItem('Medicina', 18, const Color(0xFFFFA500)),
          _buildProgramaItem('Derecho', 15, const Color(0xFF9B59B6)),
        ],
      ),
    );
  }

  Widget _buildProgramaItem(String programa, int cantidad, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              programa,
              style: const TextStyle(fontSize: 14),
            ),
          ),
          Text(
            '$cantidad estudiantes',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActividadReciente() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Actividad Reciente',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E3A59),
            ),
          ),
          const SizedBox(height: 16),
          _buildActividadItem(
            'Nueva cita agendada',
            'María González - Ingeniería',
            'Hace 10 minutos',
            const Color(0xFF50C878),
          ),
          _buildActividadItem(
            'Cita completada',
            'Juan Pérez - Psicología',
            'Hace 1 hora',
            const Color(0xFF4A90E2),
          ),
          _buildActividadItem(
            'Estudiante registrado',
            'Carlos Rodríguez - Administración',
            'Hace 2 horas',
            const Color(0xFFFFA500),
          ),
          _buildActividadItem(
            'Reporte generado',
            'Reporte mensual de noviembre',
            'Hace 3 horas',
            const Color(0xFF9B59B6),
          ),
        ],
      ),
    );
  }

  Widget _buildActividadItem(String titulo, String descripcion, String tiempo, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  descripcion,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Text(
            tiempo,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';

class AlertasPsicologosScreen extends StatefulWidget {
  const AlertasPsicologosScreen({super.key});

  @override
  State<AlertasPsicologosScreen> createState() => _AlertasPsicologosScreenState();
}

class _AlertasPsicologosScreenState extends State<AlertasPsicologosScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E1E1E),
        elevation: 0,
        title: const Text(
          'Alertas SOS',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Resumen de alertas
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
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
              children: [
                const Text(
                  'Resumen de Alertas',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _buildAlertSummary('Críticas', '3', Colors.red)),
                    const SizedBox(width: 12),
                    Expanded(child: _buildAlertSummary('Urgentes', '7', Colors.orange)),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: _buildAlertSummary('Moderadas', '12', Colors.yellow)),
                    const SizedBox(width: 12),
                    Expanded(child: _buildAlertSummary('Leves', '8', Colors.green)),
                  ],
                ),
              ],
            ),
          ),
          
          // Filtros
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF4A90E2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: Text(
                        'Todas',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E1E1E),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade600),
                    ),
                    child: const Center(
                      child: Text(
                        'Críticas',
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E1E1E),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade600),
                    ),
                    child: const Center(
                      child: Text(
                        'Hoy',
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Lista de alertas
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: 10,
              itemBuilder: (context, index) {
                return _buildAlertCard(
                  nombreEstudiante: 'Estudiante ${index + 1}',
                  programa: 'Ingeniería de Sistemas',
                  tipoAlerta: _getTipoAlerta(index),
                  hora: '${10 + index}:${(index * 10) % 60} AM',
                  descripcion: _getDescripcionAlerta(index),
                  estado: index < 3 ? 'pendiente' : 'atendida',
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlertSummary(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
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
              color: color,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildAlertCard({
    required String nombreEstudiante,
    required String programa,
    required String tipoAlerta,
    required String hora,
    required String descripcion,
    required String estado,
  }) {
    Color alertColor = _getAlertColor(tipoAlerta);
    Color estadoColor = estado == 'pendiente' ? Colors.orange : Colors.green;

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
                  color: alertColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  tipoAlerta,
                  style: TextStyle(
                    fontSize: 12,
                    color: alertColor,
                    fontWeight: FontWeight.w600,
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
              Icon(Icons.warning, color: alertColor, size: 16),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  descripcion,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[300],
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
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: estadoColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  estado == 'pendiente' ? 'Pendiente' : 'Atendida',
                  style: TextStyle(
                    fontSize: 12,
                    color: estadoColor,
                    fontWeight: FontWeight.w500,
                  ),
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
                  _showContactDialog(nombreEstudiante);
                },
                style: TextButton.styleFrom(
                  backgroundColor: alertColor,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                child: const Text(
                  'Contactar',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
              const SizedBox(width: 8),
              TextButton(
                onPressed: () {
                  _showDetailsDialog(nombreEstudiante, programa, tipoAlerta, descripcion);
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

  String _getTipoAlerta(int index) {
    switch (index % 4) {
      case 0:
        return 'Crítica';
      case 1:
        return 'Urgente';
      case 2:
        return 'Moderada';
      default:
        return 'Leve';
    }
  }

  Color _getAlertColor(String tipoAlerta) {
    switch (tipoAlerta) {
      case 'Crítica':
        return Colors.red;
      case 'Urgente':
        return Colors.orange;
      case 'Moderada':
        return Colors.yellow;
      default:
        return Colors.green;
    }
  }

  String _getDescripcionAlerta(int index) {
    switch (index % 4) {
      case 0:
        return 'Crisis de ansiedad severa - necesita intervención inmediata';
      case 1:
        return 'Pensamientos suicidas - requiere atención urgente';
      case 2:
        return 'Estrés agudo por exámenes - necesita seguimiento';
      default:
        return 'Problemas de concentración - cita de seguimiento recomendada';
    }
  }

  void _showContactDialog(String nombreEstudiante) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: Text(
          'Contactar a $nombreEstudiante',
          style: const TextStyle(color: Colors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.phone, color: Color(0xFF4A90E2)),
              title: const Text('Llamar', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Iniciando llamada...')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.message, color: Color(0xFF4A90E2)),
              title: const Text('Enviar mensaje', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Abriendo chat...')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.video_call, color: Color(0xFF4A90E2)),
              title: const Text('Videollamada', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Iniciando videollamada...')),
                );
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
        ],
      ),
    );
  }

  void _showDetailsDialog(String nombre, String programa, String tipoAlerta, String descripcion) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: Text(
          'Detalles de Alerta - $nombre',
          style: const TextStyle(color: Colors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Programa: $programa', style: const TextStyle(color: Colors.white)),
            const SizedBox(height: 8),
            Text('Tipo: $tipoAlerta', style: const TextStyle(color: Colors.white)),
            const SizedBox(height: 8),
            Text('Descripción: $descripcion', style: const TextStyle(color: Colors.white)),
            const SizedBox(height: 8),
            const Text('Historial reciente:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            Text('- Última cita: Hace 3 días', style: TextStyle(color: Colors.grey[300])),
            Text('- Estado actual: En seguimiento', style: TextStyle(color: Colors.grey[300])),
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
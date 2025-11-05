import 'package:flutter/material.dart';

class SolicitudesEstudiantesScreen extends StatefulWidget {
  const SolicitudesEstudiantesScreen({super.key});

  @override
  State<SolicitudesEstudiantesScreen> createState() => _SolicitudesEstudiantesScreenState();
}

class _SolicitudesEstudiantesScreenState extends State<SolicitudesEstudiantesScreen> {
  String _selectedFilter = 'Todas';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E1E1E),
        elevation: 0,
        title: const Text(
          'Solicitudes de Estudiantes',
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
              _exportData();
            },
            icon: const Icon(Icons.download, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        children: [
          // Filtros y búsqueda
          Container(
            margin: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Barra de búsqueda
                TextField(
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: const Color(0xFF2A2A2A),
                    hintText: 'Buscar por nombre, documento o ayuda...',
                    hintStyle: TextStyle(color: Colors.grey[400]),
                    prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                
                // Filtros de estado
                Row(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            _buildFilterChip('Todas', Colors.grey),
                            const SizedBox(width: 8),
                            _buildFilterChip('Pendientes', Colors.orange),
                            const SizedBox(width: 8),
                            _buildFilterChip('En Revisión', Colors.blue),
                            const SizedBox(width: 8),
                            _buildFilterChip('Subsanación', Colors.purple),
                            const SizedBox(width: 8),
                            _buildFilterChip('Aprobadas', Colors.green),
                            const SizedBox(width: 8),
                            _buildFilterChip('Rechazadas', Colors.red),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Estadísticas rápidas
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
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
            child: Row(
              children: [
                Expanded(child: _buildQuickStat('Pendientes', '12', Colors.orange)),
                Expanded(child: _buildQuickStat('Revisión', '8', Colors.blue)),
                Expanded(child: _buildQuickStat('Subsanación', '5', Colors.purple)),
                Expanded(child: _buildQuickStat('Aprobadas', '23', Colors.green)),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Lista de solicitudes
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: 8, // Ejemplo de solicitudes
              itemBuilder: (context, index) {
                return _buildSolicitudCard(index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, Color color) {
    final isSelected = _selectedFilter == label;
    
    return FilterChip(
      label: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : color,
          fontSize: 12,
        ),
      ),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _selectedFilter = label;
        });
      },
      backgroundColor: const Color(0xFF2A2A2A),
      selectedColor: color,
      checkmarkColor: Colors.white,
    );
  }

  Widget _buildQuickStat(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[400],
          ),
        ),
      ],
    );
  }

  Widget _buildSolicitudCard(int index) {
    final solicitudes = [
      {
        'estudiante': 'María García López',
        'documento': '1088456789',
        'ayuda': 'Beca Académica Excelencia',
        'fecha': '10 Nov 2024',
        'estado': 'Pendiente',
        'prioridad': 'Alta',
        'color': Colors.orange,
      },
      {
        'estudiante': 'Carlos Rodríguez Martínez',
        'documento': '1087654321',
        'ayuda': 'Auxilio de Transporte',
        'fecha': '09 Nov 2024',
        'estado': 'En Revisión',
        'prioridad': 'Media',
        'color': Colors.blue,
      },
      {
        'estudiante': 'Ana María Torres',
        'documento': '1089876543',
        'ayuda': 'Subsidio de Alimentación',
        'fecha': '08 Nov 2024',
        'estado': 'Subsanación',
        'prioridad': 'Alta',
        'color': Colors.purple,
      },
      {
        'estudiante': 'Luis Fernando Castillo',
        'documento': '1081234567',
        'ayuda': 'Beca Deportiva',
        'fecha': '07 Nov 2024',
        'estado': 'Aprobada',
        'prioridad': 'Media',
        'color': Colors.green,
      },
      {
        'estudiante': 'Sofía Vargas Ruiz',
        'documento': '1085678901',
        'ayuda': 'Crédito Educativo',
        'fecha': '06 Nov 2024',
        'estado': 'Rechazada',
        'prioridad': 'Baja',
        'color': Colors.red,
      },
      {
        'estudiante': 'Diego Alejandro Pérez',
        'documento': '1082345678',
        'ayuda': 'Auxilio de Libros',
        'fecha': '05 Nov 2024',
        'estado': 'Pendiente',
        'prioridad': 'Media',
        'color': Colors.orange,
      },
      {
        'estudiante': 'Laura Carolina Sánchez',
        'documento': '1088765432',
        'ayuda': 'Beca Académica Excelencia',
        'fecha': '04 Nov 2024',
        'estado': 'En Revisión',
        'prioridad': 'Alta',
        'color': Colors.blue,
      },
      {
        'estudiante': 'Juan David Ramírez',
        'documento': '1083456789',
        'ayuda': 'Subsidio de Alimentación',
        'fecha': '03 Nov 2024',
        'estado': 'Subsanación',
        'prioridad': 'Media',
        'color': Colors.purple,
      },
    ];

    final solicitud = solicitudes[index];
    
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      solicitud['estudiante'] as String,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'CC: ${solicitud['documento']}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[400],
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  if ((solicitud['prioridad'] as String) == 'Alta')
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'ALTA',
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: (solicitud['color'] as Color).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      solicitud['estado'] as String,
                      style: TextStyle(
                        fontSize: 12,
                        color: solicitud['color'] as Color,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          
          Row(
            children: [
              Icon(Icons.attach_money, color: Colors.grey[400], size: 16),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  solicitud['ayuda'] as String,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[300],
                  ),
                ),
              ),
              Icon(Icons.calendar_today, color: Colors.grey[400], size: 16),
              const SizedBox(width: 4),
              Text(
                solicitud['fecha'] as String,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[400],
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 12),
          
          // Botones de acción según estado
          _buildActionButtons(solicitud['estado'] as String, solicitud['estudiante'] as String),
        ],
      ),
    );
  }

  Widget _buildActionButtons(String estado, String estudiante) {
    switch (estado) {
      case 'Pendiente':
        return Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
              onPressed: () => _viewDetails(estudiante),
              child: const Text('Ver detalles', style: TextStyle(color: Color(0xFF4A90E2))),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: () => _startReview(estudiante),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4A90E2),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
              child: const Text('Revisar', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      case 'En Revisión':
        return Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
              onPressed: () => _viewDetails(estudiante),
              child: const Text('Ver detalles', style: TextStyle(color: Color(0xFF4A90E2))),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: () => _approveRequest(estudiante),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
              child: const Text('Aprobar', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: () => _requestSubsanation(estudiante),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
              child: const Text('Subsanar', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: () => _rejectRequest(estudiante),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
              child: const Text('Rechazar', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      case 'Subsanación':
        return Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
              onPressed: () => _viewDetails(estudiante),
              child: const Text('Ver detalles', style: TextStyle(color: Color(0xFF4A90E2))),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: () => _continueReview(estudiante),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
              child: const Text('Continuar', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      case 'Aprobada':
      case 'Rechazada':
        return Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
              onPressed: () => _viewDetails(estudiante),
              child: const Text('Ver detalles', style: TextStyle(color: Color(0xFF4A90E2))),
            ),
            const SizedBox(width: 8),
            TextButton(
              onPressed: () => _downloadDocument(estudiante),
              child: const Text('Descargar', style: TextStyle(color: Color(0xFF50C878))),
            ),
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }

  void _exportData() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Exportando datos de solicitudes...'),
        backgroundColor: Color(0xFF4A90E2),
      ),
    );
  }

  void _viewDetails(String estudiante) {
    Navigator.pushNamed(context, '/solicitud_tramites', arguments: estudiante);
  }

  void _startReview(String estudiante) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Iniciando revisión de: $estudiante'),
        backgroundColor: const Color(0xFF4A90E2),
      ),
    );
  }

  void _approveRequest(String estudiante) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: const Text('Aprobar Solicitud', style: TextStyle(color: Colors.white)),
        content: Text('¿Estás seguro de aprobar la solicitud de $estudiante?', style: const TextStyle(color: Colors.white)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar', style: TextStyle(color: Color(0xFF4A90E2))),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Solicitud aprobada exitosamente'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Aprobar', style: TextStyle(color: Colors.green)),
          ),
        ],
      ),
    );
  }

  void _rejectRequest(String estudiante) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: const Text('Rechazar Solicitud', style: TextStyle(color: Colors.white)),
        content: Text('¿Estás seguro de rechazar la solicitud de $estudiante?', style: const TextStyle(color: Colors.white)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar', style: TextStyle(color: Color(0xFF4A90E2))),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Solicitud rechazada'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: const Text('Rechazar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _requestSubsanation(String estudiante) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: const Text('Enviar a Subsanación', style: TextStyle(color: Colors.white)),
        content: Text('¿Deseas enviar la solicitud de $estudiante a subsanación?', style: const TextStyle(color: Colors.white)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar', style: TextStyle(color: Color(0xFF4A90E2))),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Solicitud enviada a subsanación'),
                  backgroundColor: Colors.purple,
                ),
              );
            },
            child: const Text('Enviar', style: TextStyle(color: Colors.purple)),
          ),
        ],
      ),
    );
  }

  void _continueReview(String estudiante) {
    Navigator.pushNamed(context, '/solicitud_tramites', arguments: estudiante);
  }

  void _downloadDocument(String estudiante) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Descargando documentos de: $estudiante'),
        backgroundColor: const Color(0xFF50C878),
      ),
    );
  }
}
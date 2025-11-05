import 'package:flutter/material.dart';

class GestionAyudasScreen extends StatefulWidget {
  const GestionAyudasScreen({super.key});

  @override
  State<GestionAyudasScreen> createState() => _GestionAyudasScreenState();
}

class _GestionAyudasScreenState extends State<GestionAyudasScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E1E1E),
        elevation: 0,
        title: const Text(
          'Gestión de Ayudas',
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
              _showAddAyudaDialog();
            },
            icon: const Icon(Icons.add, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        children: [
          // Estadísticas generales
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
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
                const Text(
                  'Resumen de Ayudas',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _buildStatCard('Activas', '8', const Color(0xFF50C878))),
                    const SizedBox(width: 12),
                    Expanded(child: _buildStatCard('En Revisión', '15', const Color(0xFFFFA500))),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: _buildStatCard('Aprobadas', '42', const Color(0xFF4A90E2))),
                    const SizedBox(width: 12),
                    Expanded(child: _buildStatCard('Presupuesto', '\$45M', const Color(0xFF9B59B6))),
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
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2A2A2A),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: 'Todas',
                        isExpanded: true,
                        dropdownColor: const Color(0xFF2A2A2A),
                        style: const TextStyle(color: Colors.white),
                        items: ['Todas', 'Becas', 'Auxilios', 'Subsidios', 'Créditos'].map((String item) {
                          return DropdownMenuItem<String>(
                            value: item,
                            child: Text(item),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {});
                        },
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                IconButton(
                  onPressed: () {
                    // Filtrar
                  },
                  icon: const Icon(Icons.filter_list, color: Color(0xFF4A90E2)),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Lista de ayudas
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: 6, // Ejemplo de ayudas
              itemBuilder: (context, index) {
                return _buildAyudaCard(index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Color color) {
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
              fontSize: 20,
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

  Widget _buildAyudaCard(int index) {
    final ayudas = [
      {
        'nombre': 'Beca Académica Excelencia',
        'tipo': 'Beca',
        'monto': '\$2.500.000',
        'estado': 'Activa',
        'solicitudes': '12/20',
        'fechaCierre': '30 Nov 2024',
        'color': const Color(0xFF50C878),
      },
      {
        'nombre': 'Auxilio de Transporte',
        'tipo': 'Auxilio',
        'monto': '\$200.000',
        'estado': 'Activa',
        'solicitudes': '45/50',
        'fechaCierre': '15 Nov 2024',
        'color': const Color(0xFF4A90E2),
      },
      {
        'nombre': 'Subsidio de Alimentación',
        'tipo': 'Subsidio',
        'monto': '\$150.000',
        'estado': 'En Revisión',
        'solicitudes': '8/30',
        'fechaCierre': '20 Nov 2024',
        'color': const Color(0xFFFFA500),
      },
      {
        'nombre': 'Beca Deportiva',
        'tipo': 'Beca',
        'monto': '\$3.000.000',
        'estado': 'Activa',
        'solicitudes': '5/10',
        'fechaCierre': '10 Dic 2024',
        'color': const Color(0xFF9B59B6),
      },
      {
        'nombre': 'Crédito Educativo',
        'tipo': 'Crédito',
        'monto': '\$5.000.000',
        'estado': 'Activa',
        'solicitudes': '3/15',
        'fechaCierre': '31 Dic 2024',
        'color': const Color(0xFFE74C3C),
      },
      {
        'nombre': 'Auxilio de Libros',
        'tipo': 'Auxilio',
        'monto': '\$300.000',
        'estado': 'Cerrada',
        'solicitudes': '25/25',
        'fechaCierre': '31 Oct 2024',
        'color': Colors.grey,
      },
    ];

    final ayuda = ayudas[index];
    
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
                      ayuda['nombre'] as String,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      ayuda['tipo'] as String,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[400],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: (ayuda['estado'] as String) == 'Activa' 
                    ? Colors.green.withOpacity(0.2)
                    : (ayuda['estado'] as String) == 'En Revisión'
                      ? Colors.orange.withOpacity(0.2)
                      : Colors.grey.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  ayuda['estado'] as String,
                  style: TextStyle(
                    fontSize: 12,
                    color: (ayuda['estado'] as String) == 'Activa' 
                      ? Colors.green
                      : (ayuda['estado'] as String) == 'En Revisión'
                        ? Colors.orange
                        : Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.attach_money, color: ayuda['color'] as Color, size: 16),
              const SizedBox(width: 4),
              Text(
                ayuda['monto'] as String,
                style: TextStyle(
                  fontSize: 14,
                  color: ayuda['color'] as Color,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 16),
              Icon(Icons.people, color: ayuda['color'] as Color, size: 16),
              const SizedBox(width: 4),
              Text(
                'Solicitudes: ${ayuda['solicitudes']}',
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
              Icon(Icons.event, color: ayuda['color'] as Color, size: 16),
              const SizedBox(width: 4),
              Text(
                'Cierra: ${ayuda['fechaCierre']}',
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
                  _viewApplications(ayuda['nombre'] as String);
                },
                child: Text(
                  'Ver solicitudes',
                  style: TextStyle(
                    color: ayuda['color'] as Color,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: () {
                  _editAyuda(ayuda['nombre'] as String);
                },
                icon: Icon(Icons.edit, color: ayuda['color'] as Color, size: 20),
              ),
              IconButton(
                onPressed: () {
                  _toggleAyudaStatus(ayuda['nombre'] as String, ayuda['estado'] as String);
                },
                icon: Icon(
                  (ayuda['estado'] as String) == 'Activa' ? Icons.pause : Icons.play_arrow,
                  color: ayuda['color'] as Color,
                  size: 20,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showAddAyudaDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: const Text(
          'Nueva Ayuda Económica',
          style: TextStyle(color: Colors.white),
        ),
        content: const Text(
          'Funcionalidad para crear una nueva ayuda económica',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar', style: TextStyle(color: Color(0xFF4A90E2))),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Crear', style: TextStyle(color: Color(0xFF4A90E2))),
          ),
        ],
      ),
    );
  }

  void _viewApplications(String ayudaName) {
    Navigator.pushNamed(context, '/solicitudes_estudiantes', arguments: ayudaName);
  }

  void _editAyuda(String ayudaName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Editando: $ayudaName'),
        backgroundColor: const Color(0xFF4A90E2),
      ),
    );
  }

  void _toggleAyudaStatus(String ayudaName, String currentStatus) {
    final newStatus = currentStatus == 'Activa' ? 'Pausada' : 'Activa';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$ayudaName ahora está $newStatus'),
        backgroundColor: const Color(0xFF50C878),
      ),
    );
  }
}
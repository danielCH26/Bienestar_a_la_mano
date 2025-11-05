import 'package:flutter/material.dart';

class SeguimientoScreen extends StatefulWidget {
  const SeguimientoScreen({super.key});

  @override
  State<SeguimientoScreen> createState() => _SeguimientoScreenState();
}

class _SeguimientoScreenState extends State<SeguimientoScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  double _currentMood = 3.0;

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
        backgroundColor: const Color(0xFF121212),
        title: const Text(
          'Mi Seguimiento',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.blue,
          labelColor: Colors.blue,
          unselectedLabelColor: Colors.grey,
          tabs: const [
            Tab(text: 'Resumen'),
            Tab(text: 'Registro Diario'),
            Tab(text: 'Historial'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildResumen(),
          _buildRegistroDiario(),
          _buildHistorial(),
        ],
      ),
    );
  }

  Widget _buildResumen() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildEstadoGeneralCard(),
          const SizedBox(height: 20),
          _buildEstadoAnimoSemanal(),
          const SizedBox(height: 20),
          _buildEstadisticasRow(),
          const SizedBox(height: 20),
          _buildActividadesRecientes(),
        ],
      ),
    );
  }

  Widget _buildEstadoGeneralCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.withOpacity(0.8), Colors.blue.withOpacity(0.6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Estado General',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildEstadoItem('Sesiones', '12', Icons.calendar_today),
              ),
              Expanded(
                child: _buildEstadoItem('Talleres', '8', Icons.groups),
              ),
              Expanded(
                child: _buildEstadoItem('Progreso', '75%', Icons.trending_up),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEstadoItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 24),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.8),
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildEstadoAnimoSemanal() {
    final dias = ['Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb', 'Dom'];
    final estados = [3.0, 3.5, 2.8, 4.0, 3.2, 3.8, 4.2];
    
    return Card(
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Estado de Ánimo - Última Semana',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(7, (index) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: 30,
                        height: estados[index] * 35,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.blue, Colors.lightBlue],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        dias[index],
                        style: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        _getEmojiForEstado(estados[index]),
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getEmojiForEstado(double estado) {
    if (estado <= 1.5) return '😢';
    if (estado <= 2.5) return '😔';
    if (estado <= 3.5) return '😐';
    if (estado <= 4.5) return '🙂';
    return '😊';
  }

  Widget _buildEstadisticasRow() {
    return Row(
      children: [
        Expanded(
          child: _buildEstadisticaCard('Mejora Semanal', '+15%', Colors.green),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildEstadisticaCard('Promedio Mensual', '3.5', Colors.blue),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildEstadisticaCard('Días Activos', '24', Colors.orange),
        ),
      ],
    );
  }

  Widget _buildEstadisticaCard(String title, String value, Color color) {
    return Card(
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                color: color,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                color: Colors.grey[400],
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActividadesRecientes() {
    return Card(
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Actividades Recientes',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildActividadItem('Taller de Mindfulness', 'Hoy, 2:00 PM', Colors.green),
            _buildActividadItem('Sesión con Psicólogo', 'Ayer, 10:00 AM', Colors.blue),
            _buildActividadItem('Registro Emocional', 'Hace 2 días', Colors.orange),
          ],
        ),
      ),
    );
  }

  Widget _buildActividadItem(String titulo, String fecha, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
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
            child: Text(
              titulo,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
          ),
          Text(
            fecha,
            style: TextStyle(
              color: Colors.grey[400],
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRegistroDiario() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '¿Cómo te sientes hoy?',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          _buildEstadoAnimoSelector(),
          const SizedBox(height: 24),
          TextField(
            maxLines: 4,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.grey[800],
              hintText: 'Describe cómo te sientes hoy...',
              hintStyle: TextStyle(color: Colors.grey[400]),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 20),
          _buildEmocionesList(),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                _mostrarConfirmacionRegistro();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Guardar Registro',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEstadoAnimoSelector() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildEmocionButton('😢', 1),
            _buildEmocionButton('😔', 2),
            _buildEmocionButton('😐', 3),
            _buildEmocionButton('🙂', 4),
            _buildEmocionButton('😊', 5),
          ],
        ),
        Slider(
          value: _currentMood,
          min: 1,
          max: 5,
          divisions: 4,
          activeColor: Colors.blue,
          inactiveColor: Colors.grey,
          onChanged: (value) {
            setState(() {
              _currentMood = value;
            });
          },
        ),
      ],
    );
  }

  Widget _buildEmocionButton(String emoji, double value) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentMood = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: _currentMood == value ? Colors.blue.withOpacity(0.2) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          emoji,
          style: const TextStyle(fontSize: 32),
        ),
      ),
    );
  }

  Widget _buildEmocionesList() {
    final emociones = [
      'Feliz', 'Triste', 'Ansioso', 'Enojado', 'Cansado',
      'Motivado', 'Estresado', 'Calmado', 'Confundido', 'Agradecido'
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Selecciona las emociones que sientes:',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: emociones.map((emocion) {
            return _buildEmocionChip(emocion);
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildEmocionChip(String emocion) {
    return FilterChip(
      label: Text(emocion),
      labelStyle: const TextStyle(color: Colors.white),
      backgroundColor: Colors.grey[800],
      selectedColor: Colors.blue.withOpacity(0.3),
      checkmarkColor: Colors.blue,
      onSelected: (bool value) {},
    );
  }

  Widget _buildHistorial() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildHistorialCard(
          '15 de Nov, 2024',
          'Me sentí bastante bien hoy, logré terminar todas mis tareas.',
          4.0,
          ['Feliz', 'Motivado'],
        ),
        const SizedBox(height: 12),
        _buildHistorialCard(
          '14 de Nov, 2024',
          'Día un poco estresante con los exámenes, pero logré avanzar.',
          2.5,
          ['Estresado', 'Cansado'],
        ),
        const SizedBox(height: 12),
        _buildHistorialCard(
          '13 de Nov, 2024',
          'Excelente sesión con el psicólogo, me siento más aliviado.',
          4.5,
          ['Feliz', 'Calmado', 'Agradecido'],
        ),
      ],
    );
  }

  Widget _buildHistorialCard(String fecha, String descripcion, double estado, List<String> emociones) {
    return Card(
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  fecha,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: List.generate(5, (index) {
                    return Icon(
                      index < estado ? Icons.star : Icons.star_border,
                      color: Colors.orange,
                      size: 16,
                    );
                  }),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              descripcion,
              style: TextStyle(
                color: Colors.grey[300],
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 4,
              children: emociones.map((emocion) {
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    emocion,
                    style: const TextStyle(
                      color: Colors.blue,
                      fontSize: 12,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  void _mostrarConfirmacionRegistro() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E1E1E),
          title: const Text(
            'Registro Guardado',
            style: TextStyle(color: Colors.white),
          ),
          content: const Text(
            'Tu registro emocional ha sido guardado exitosamente. ¡Sigue así!',
            style: TextStyle(color: Colors.grey),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _tabController.animateTo(2);
              },
              child: const Text(
                'OK',
                style: TextStyle(color: Colors.blue),
              ),
            ),
          ],
        );
      },
    );
  }
}
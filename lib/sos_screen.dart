import 'package:flutter/material.dart';

class SosScreen extends StatefulWidget {
  const SosScreen({super.key});

  @override
  State<SosScreen> createState() => _SosScreenState();
}

class _SosScreenState extends State<SosScreen> {
  bool _isEmergencyActive = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        title: const Text(
          'Ayuda SOS',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: _buildEmergenciaTab(),
    );
  }

  Widget _buildEmergenciaTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildEmergencyButton(),
          const SizedBox(height: 24),
          _buildQuickActions(),
          const SizedBox(height: 24),
          _buildEmergencyInfo(),
          const SizedBox(height: 24),
          _buildRecentAlerts(),
        ],
      ),
    );
  }

  Widget _buildEmergencyButton() {
    return Center(
      child: GestureDetector(
        onTap: () {
          _activarEmergencia();
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: _isEmergencyActive
                  ? [Colors.orange, Colors.red.shade900]
                  : [Colors.red.shade600, Colors.red.shade900],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: _isEmergencyActive
                    ? Colors.red.withOpacity(0.6)
                    : Colors.red.withOpacity(0.3),
                spreadRadius: _isEmergencyActive ? 8 : 4,
                blurRadius: _isEmergencyActive ? 20 : 12,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _isEmergencyActive ? Icons.stop : Icons.sos,
                color: Colors.white,
                size: 60,
              ),
              const SizedBox(height: 16),
              Text(
                'Mantener Presionado',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Acciones Rápidas',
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
              child: _buildQuickActionCard(
                'Llamar Psicólogo',
                Icons.phone,
                Colors.green,
                () => _makePhoneCall('1234567890'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildQuickActionCard(
                'Chat de Ayuda',
                Icons.chat,
                Colors.blue,
                () => _iniciarChatAyuda(),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickActionCard(
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: const Color(0xFF1E1E1E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmergencyInfo() {
    return Card(
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Información de Emergencia',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            _buildInfoItem(
              'Línea de Crisis Nacional',
              '1-800-273-8255',
              Icons.phone,
              Colors.red,
            ),
            _buildInfoItem(
              'Servicio Médico UPB',
              '123-456-7890',
              Icons.local_hospital,
              Colors.green,
            ),
            _buildInfoItem(
              'Seguridad Campus',
              '123-456-7891',
              Icons.security,
              Colors.blue,
            ),
            _buildInfoItem(
              'Bienestar Estudiantil',
              '123-456-7892',
              Icons.support_agent,
              Colors.orange,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(color: Colors.grey[400], fontSize: 12),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.phone, color: color, size: 20),
            onPressed: () => _makePhoneCall(value),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentAlerts() {
    return Card(
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Alertas Recientes',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            _buildAlertItem(
              'Hoy, 2:30 PM',
              'Alerta de ansiedad',
              'Enviado a psicólogo',
              Colors.orange,
            ),
            _buildAlertItem(
              'Ayer, 10:15 AM',
              'Situación de crisis',
              'Contactado amigo de confianza',
              Colors.red,
            ),
            _buildAlertItem(
              'Hace 3 días',
              'Estrés académico',
              'Iniciada sesión de chat',
              Colors.blue,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlertItem(
    String fecha,
    String tipo,
    String accion,
    Color color,
  ) {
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tipo,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '$fecha - $accion',
                  style: TextStyle(color: Colors.grey[400], fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _activarEmergencia() {
    setState(() {
      _isEmergencyActive = !_isEmergencyActive;
    });

    if (_isEmergencyActive) {
      _mostrarDialogoEmergenciaActiva();
    }
  }

  void _mostrarDialogoEmergenciaActiva() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E1E1E),
          title: const Text(
            'Alerta de Emergencia Activada',
            style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
          ),
          content: const Text(
            'Se ha notificado a tus contactos de emergencia y al personal de bienestar. Tu ubicación actual ha sido compartida.',
            style: TextStyle(color: Colors.grey),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text(
                'Entendido',
                style: TextStyle(color: Colors.blue),
              ),
            ),
          ],
        );
      },
    );
  }

  void _makePhoneCall(String phoneNumber) {
    _mostrarMensaje('Llamando al $phoneNumber...');
    // En una implementación real, aquí se usaría url_launcher
    // Por ahora solo mostramos un mensaje
  }

  void _sendMessage(String phoneNumber) {
    _mostrarMensaje('Abriendo mensajería para $phoneNumber...');
    // En una implementación real, aquí se usaría url_launcher
    // Por ahora solo mostramos un mensaje
  }

  void _iniciarChatAyuda() {
    _mostrarMensaje('Iniciando chat de ayuda...');
  }

  void _mostrarMensaje(String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensaje), backgroundColor: Colors.blue),
    );
  }
}

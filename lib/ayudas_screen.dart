import 'package:flutter/material.dart';

class AyudasScreen extends StatefulWidget {
  const AyudasScreen({super.key});

  @override
  State<AyudasScreen> createState() => _AyudasScreenState();
}

class _AyudasScreenState extends State<AyudasScreen> with SingleTickerProviderStateMixin {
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
        backgroundColor: const Color(0xFF121212),
        title: const Text(
          'Ayudas Económicas',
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
            Tab(text: 'Disponibles'),
            Tab(text: 'Mis Solicitudes'),
            Tab(text: 'Nueva Solicitud'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildAyudasDisponibles(),
          _buildMisSolicitudes(),
          _buildNuevaSolicitud(),
        ],
      ),
    );
  }

  Widget _buildAyudasDisponibles() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildAyudaCard(
          'Beca Alimentación',
          'Apoyo económico para estudiantes con bajos recursos económicos',
          '\$500.000',
          'Hasta 15 de Nov',
          'assets/images/logo_upb_1.png',
          Colors.green,
        ),
        const SizedBox(height: 16),
        _buildAyudaCard(
          'Beca Transporte',
          'Ayuda para cubrir gastos de transporte al campus',
          '\$200.000',
          'Hasta 20 de Nov',
          'assets/images/logo_upb_2.png',
          Colors.blue,
        ),
        const SizedBox(height: 16),
        _buildAyudaCard(
          'Beca Tecnología',
          'Apoyo para compra de dispositivos tecnológicos',
          '\$800.000',
          'Hasta 30 de Nov',
          'assets/images/logo_upb_3.png',
          Colors.orange,
        ),
        const SizedBox(height: 16),
        _buildAyudaCard(
          'Fondo de Emergencia',
          'Ayuda económica para situaciones de emergencia',
          'Variable',
          'Permanente',
          'assets/images/logo_upb_4.png',
          Colors.red,
        ),
      ],
    );
  }

  Widget _buildMisSolicitudes() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildSolicitudCard(
          'Beca Alimentación',
          'En revisión',
          '12 de Nov, 2024',
          Colors.orange,
        ),
        const SizedBox(height: 16),
        _buildSolicitudCard(
          'Beca Transporte',
          'Aprobada',
          '5 de Nov, 2024',
          Colors.green,
        ),
        const SizedBox(height: 16),
        _buildSolicitudCard(
          'Beca Tecnología',
          'Rechazada',
          '28 de Oct, 2024',
          Colors.red,
        ),
      ],
    );
  }

  Widget _buildNuevaSolicitud() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Solicitar Nueva Ayuda',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          DropdownButtonFormField<String>(
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.grey[800],
              hintText: 'Tipo de ayuda',
              hintStyle: TextStyle(color: Colors.grey[400]),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
            dropdownColor: Colors.grey[800],
            items: const [
              DropdownMenuItem(
                value: 'alimentacion',
                child: Text('Beca Alimentación', style: TextStyle(color: Colors.white)),
              ),
              DropdownMenuItem(
                value: 'transporte',
                child: Text('Beca Transporte', style: TextStyle(color: Colors.white)),
              ),
              DropdownMenuItem(
                value: 'tecnologia',
                child: Text('Beca Tecnología', style: TextStyle(color: Colors.white)),
              ),
              DropdownMenuItem(
                value: 'emergencia',
                child: Text('Fondo de Emergencia', style: TextStyle(color: Colors.white)),
              ),
            ],
            onChanged: (value) {},
          ),
          const SizedBox(height: 16),
          TextField(
            maxLines: 4,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.grey[800],
              hintText: 'Describe tu situación y por qué necesitas esta ayuda...',
              hintStyle: TextStyle(color: Colors.grey[400]),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.grey[800],
              hintText: 'Monto solicitado (opcional)',
              hintStyle: TextStyle(color: Colors.grey[400]),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Documentos requeridos:',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          _buildDocumentoItem('Certificado de ingresos familiares'),
          _buildDocumentoItem('Comprobante de matrícula'),
          _buildDocumentoItem('Carta de solicitud'),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                _mostrarConfirmacionSolicitud();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Enviar Solicitud',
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

  Widget _buildAyudaCard(
    String titulo,
    String descripcion,
    String monto,
    String fechaLimite,
    String imagen,
    Color color,
  ) {
    return Card(
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.monetization_on,
                color: color,
                size: 30,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    descripcion,
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontSize: 12,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  monto,
                  style: TextStyle(
                    color: color,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  fechaLimite,
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSolicitudCard(
    String titulo,
    String estado,
    String fecha,
    Color color,
  ) {
    return Card(
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Icon(
                Icons.description,
                color: color,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Enviada: $fecha',
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                estado,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDocumentoItem(String documento) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(
            Icons.attach_file,
            color: Colors.grey[400],
            size: 16,
          ),
          const SizedBox(width: 8),
          Text(
            documento,
            style: TextStyle(
              color: Colors.grey[300],
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  void _mostrarConfirmacionSolicitud() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E1E1E),
          title: const Text(
            'Solicitud Enviada',
            style: TextStyle(color: Colors.white),
          ),
          content: const Text(
            'Tu solicitud de ayuda económica ha sido enviada exitosamente. Te notificaremos sobre el estado de tu solicitud.',
            style: TextStyle(color: Colors.grey),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _tabController.animateTo(1);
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
import 'package:flutter/material.dart';

class SolicitudTramitesScreen extends StatefulWidget {
  const SolicitudTramitesScreen({super.key});

  @override
  State<SolicitudTramitesScreen> createState() => _SolicitudTramitesScreenState();
}

class _SolicitudTramitesScreenState extends State<SolicitudTramitesScreen> {
  String _selectedTab = 'informacion';
  final TextEditingController _observacionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E1E1E),
        elevation: 0,
        title: const Text(
          'Detalles de Solicitud',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        actions: [
          IconButton(
            onPressed: () {
              _printDocument();
            },
            icon: const Icon(Icons.print, color: Colors.white),
          ),
          IconButton(
            onPressed: () {
              _shareDocument();
            },
            icon: const Icon(Icons.share, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        children: [
          // Pestañas de navegación
          Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF2A2A2A),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _buildTab('informacion', 'Información'),
                ),
                Expanded(
                  child: _buildTab('documentos', 'Documentos'),
                ),
                Expanded(
                  child: _buildTab('historial', 'Historial'),
                ),
              ],
            ),
          ),
          
          // Contenido según la pestaña seleccionada
          Expanded(
            child: _buildTabContent(),
          ),
          
          // Panel de acciones
          _buildActionPanel(),
        ],
      ),
    );
  }

  Widget _buildTab(String tabKey, String label) {
    final isSelected = _selectedTab == tabKey;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTab = tabKey;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF4A90E2) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey[400],
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_selectedTab) {
      case 'informacion':
        return _buildInformationTab();
      case 'documentos':
        return _buildDocumentsTab();
      case 'historial':
        return _buildHistoryTab();
      default:
        return _buildInformationTab();
    }
  }

  Widget _buildInformationTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Información del estudiante
          _buildInfoSection(
            'Información del Estudiante',
            Icons.person,
            const Color(0xFF4A90E2),
            [
              _buildInfoRow('Nombre completo', 'María García López'),
              _buildInfoRow('Documento', '1088456789'),
              _buildInfoRow('Email', 'maria.garcia@upb.edu.co'),
              _buildInfoRow('Teléfono', '+57 300 123 4567'),
              _buildInfoRow('Programa', 'Ingeniería de Sistemas'),
              _buildInfoRow('Semestre', '7° Semestre'),
              _buildInfoRow('Promedio', '4.2 / 5.0'),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Información de la solicitud
          _buildInfoSection(
            'Información de la Solicitud',
            Icons.description,
            const Color(0xFF50C878),
            [
              _buildInfoRow('Tipo de ayuda', 'Beca Académica Excelencia'),
              _buildInfoRow('Fecha de solicitud', '10 de Noviembre, 2024'),
              _buildInfoRow('Estado actual', 'En Revisión'),
              _buildInfoRow('Prioridad', 'Alta'),
              _buildInfoRow('Monto solicitado', '\$2.500.000'),
              _buildInfoRow('Periodo', '2025-1'),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Información socioeconómica
          _buildInfoSection(
            'Información Socioeconómica',
            Icons.family_restroom,
            const Color(0xFF9B59B6),
            [
              _buildInfoRow('Estrato', '2'),
              _buildInfoRow('SISBÉN', 'B2'),
              _buildInfoRow('Ingresos familiares', '\$1.200.000'),
              _buildInfoRow('Personas a cargo', '3'),
              _buildInfoRow('Vivienda', 'Propia'),
              _buildInfoRow('Situación especial', 'Madre cabeza de familia'),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Información académica
          _buildInfoSection(
            'Información Académica',
            Icons.school,
            const Color(0xFFFFA500),
            [
              _buildInfoRow('Créditos inscritos', '18'),
              _buildInfoRow('Créditos aprobados', '102'),
              _buildInfoRow('Porcentaje de avance', '56.7%'),
              _buildInfoRow('Materias perdidas', '0'),
              _buildInfoRow('Distinciones', 'Lista de honor 2023-2'),
              _buildInfoRow('Participación', 'Representante estudiantil'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Documentos Adjuntos',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          
          _buildDocumentCard(
            'Certificado de Estudios',
            'certificado_estudios.pdf',
            'PDF • 2.3 MB',
            Icons.description,
            Colors.green,
            true,
          ),
          
          _buildDocumentCard(
            'Certificado de Ingresos',
            'certificado_ingresos.pdf',
            'PDF • 1.5 MB',
            Icons.attach_money,
            Colors.blue,
            true,
          ),
          
          _buildDocumentCard(
            'Recibo de Servicios',
            'recibo_servicios.jpg',
            'Imagen • 850 KB',
            Icons.receipt,
            Colors.orange,
            true,
          ),
          
          _buildDocumentCard(
            'Cédula de Ciudadanía',
            'cedula_frente.jpg',
            'Imagen • 1.2 MB',
            Icons.badge,
            Colors.purple,
            true,
          ),
          
          _buildDocumentCard(
            'Cédula de Ciudadanía (Reverso)',
            'cedula_reverso.jpg',
            'Imagen • 1.1 MB',
            Icons.badge,
            Colors.purple,
            true,
          ),
          
          _buildDocumentCard(
            'Formato de Solicitud',
            'formato_solicitud.pdf',
            'PDF • 450 KB',
            Icons.assignment,
            Colors.red,
            false, // Pendiente
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Historial de la Solicitud',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          
          _buildHistoryItem(
            'Solicitud creada',
            '10 Nov 2024 - 09:30 AM',
            'El estudiante ha creado la solicitud correctamente.',
            Icons.add_circle,
            Colors.blue,
          ),
          
          _buildHistoryItem(
            'Documentos verificados',
            '10 Nov 2024 - 11:45 AM',
            'Se han verificado todos los documentos adjuntos.',
            Icons.verified,
            Colors.green,
          ),
          
          _buildHistoryItem(
            'En revisión inicial',
            '11 Nov 2024 - 08:15 AM',
            'La solicitud ha pasado a revisión por el comité.',
            Icons.search,
            Colors.orange,
          ),
          
          _buildHistoryItem(
            'Observación agregada',
            '11 Nov 2024 - 02:30 PM',
            'Se solicita certificado de matrícula actualizado.',
            Icons.comment,
            Colors.purple,
          ),
          
          _buildHistoryItem(
            'Documento actualizado',
            '12 Nov 2024 - 10:00 AM',
            'El estudiante ha adjuntado el certificado solicitado.',
            Icons.upload_file,
            Colors.blue,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection(String title, IconData icon, Color color, List<Widget> children) {
    return Container(
      width: double.infinity,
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
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              '$label:',
              style: TextStyle(
                color: Colors.grey[400],
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentCard(
    String title,
    String fileName,
    String fileInfo,
    IconData icon,
    Color color,
    bool isUploaded,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isUploaded ? color.withOpacity(0.3) : Colors.grey.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isUploaded ? color.withOpacity(0.2) : Colors.grey.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: isUploaded ? color : Colors.grey,
              size: 20,
            ),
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
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  fileName,
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 12,
                  ),
                ),
                Text(
                  fileInfo,
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              IconButton(
                onPressed: () {
                  _viewDocument(fileName);
                },
                icon: Icon(Icons.visibility, color: color, size: 20),
              ),
              IconButton(
                onPressed: () {
                  _downloadDocument(fileName);
                },
                icon: Icon(Icons.download, color: color, size: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(
    String title,
    String dateTime,
    String description,
    IconData icon,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 2),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(icon, color: color, size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                      dateTime,
                      style: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    color: Colors.grey[300],
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionPanel() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Agregar Observación',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _observacionController,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xFF2A2A2A),
              hintText: 'Escribe una observación sobre esta solicitud...',
              hintStyle: TextStyle(color: Colors.grey[400]),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
            maxLines: 2,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    _rejectRequest();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Rechazar',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    _requestSubsanation();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Subsanar',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    _approveRequest();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Aprobar',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _printDocument() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Preparando documento para impresión...'),
        backgroundColor: Color(0xFF4A90E2),
      ),
    );
  }

  void _shareDocument() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Enlace de documento copiado al portapapeles'),
        backgroundColor: Color(0xFF4A90E2),
      ),
    );
  }

  void _viewDocument(String fileName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Abriendo: $fileName'),
        backgroundColor: const Color(0xFF4A90E2),
      ),
    );
  }

  void _downloadDocument(String fileName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Descargando: $fileName'),
        backgroundColor: const Color(0xFF50C878),
      ),
    );
  }

  void _approveRequest() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: const Text('Aprobar Solicitud', style: TextStyle(color: Colors.white)),
        content: const Text('¿Estás seguro de aprobar esta solicitud? Esta acción es irreversible.', style: TextStyle(color: Colors.white)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar', style: TextStyle(color: Color(0xFF4A90E2))),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context); // Volver a la lista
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

  void _rejectRequest() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: const Text('Rechazar Solicitud', style: TextStyle(color: Colors.white)),
        content: const Text('¿Estás seguro de rechazar esta solicitud? Esta acción es irreversible.', style: TextStyle(color: Colors.white)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar', style: TextStyle(color: Color(0xFF4A90E2))),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context); // Volver a la lista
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

  void _requestSubsanation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: const Text('Enviar a Subsanación', style: TextStyle(color: Colors.white)),
        content: const Text('¿Deseas enviar esta solicitud a subsanación? El estudiante deberá adjuntar los documentos solicitados.', style: TextStyle(color: Colors.white)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar', style: TextStyle(color: Color(0xFF4A90E2))),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context); // Volver a la lista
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

  @override
  void dispose() {
    _observacionController.dispose();
    super.dispose();
  }
}
import 'package:flutter/material.dart';

class NuevaActividadScreen extends StatefulWidget {
  const NuevaActividadScreen({super.key});

  @override
  State<NuevaActividadScreen> createState() => _NuevaActividadScreenState();
}

class _NuevaActividadScreenState extends State<NuevaActividadScreen> {
  final _formKey = GlobalKey<FormState>();
  final _tituloController = TextEditingController();
  final _descripcionController = TextEditingController();
  final _fechaController = TextEditingController();
  final _horaController = TextEditingController();
  final _duracionController = TextEditingController();
  final _cuposController = TextEditingController();
  final _lugarController = TextEditingController();
  
  String _tipoActividad = 'Taller';
  String _facultad = 'Todas';
  bool _requiereInscripcion = true;
  bool _esVirtual = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E1E1E),
        elevation: 0,
        title: const Text(
          'Nueva Actividad',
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
          TextButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                _showPreviewDialog();
              }
            },
            child: const Text(
              'Previsualizar',
              style: TextStyle(color: Color(0xFF4A90E2)),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Información básica
              _buildSectionTitle('Información Básica'),
              const SizedBox(height: 16),
              
              _buildTextField(
                controller: _tituloController,
                label: 'Título de la actividad',
                hint: 'Ej: Taller de manejo del estrés',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingresa un título';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              _buildTextField(
                controller: _descripcionController,
                label: 'Descripción',
                hint: 'Describe la actividad, objetivos y contenido',
                maxLines: 4,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingresa una descripción';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              _buildDropdownField(
                label: 'Tipo de actividad',
                value: _tipoActividad,
                items: ['Taller', 'Charla', 'Curso', 'Sesión', 'Evento'],
                onChanged: (value) {
                  setState(() {
                    _tipoActividad = value!;
                  });
                },
              ),
              const SizedBox(height: 24),
              
              // Programación
              _buildSectionTitle('Programación'),
              const SizedBox(height: 16),
              
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _fechaController,
                      label: 'Fecha',
                      hint: 'DD/MM/YYYY',
                      onTap: () => _selectDate(),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildTextField(
                      controller: _horaController,
                      label: 'Hora',
                      hint: 'HH:MM',
                      onTap: () => _selectTime(),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _duracionController,
                      label: 'Duración (horas)',
                      hint: 'Ej: 2',
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildTextField(
                      controller: _cuposController,
                      label: 'Cupos disponibles',
                      hint: 'Ej: 30',
                      keyboardType: TextInputType.number,
                      validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Requerido';
                    }
                    return null;
                  },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              
              _buildTextField(
                controller: _lugarController,
                label: 'Lugar',
                hint: _esVirtual ? 'Link de la reunión' : 'Ej: Sala de conferencias A',
              ),
              const SizedBox(height: 24),
              
              // Configuración
              _buildSectionTitle('Configuración'),
              const SizedBox(height: 16),
              
              _buildDropdownField(
                label: 'Facultad',
                value: _facultad,
                items: ['Todas', 'Ingeniería', 'Ciencias', 'Artes', 'Salud', 'Educación'],
                onChanged: (value) {
                  setState(() {
                    _facultad = value!;
                  });
                },
              ),
              const SizedBox(height: 16),
              
              _buildSwitchTile(
                title: 'Requiere inscripción previa',
                subtitle: 'Los estudiantes deben inscribirse antes de la actividad',
                value: _requiereInscripcion,
                onChanged: (value) {
                  setState(() {
                    _requiereInscripcion = value;
                  });
                },
              ),
              const SizedBox(height: 8),
              
              _buildSwitchTile(
                title: 'Actividad virtual',
                subtitle: 'Se realizará por plataforma digital',
                value: _esVirtual,
                onChanged: (value) {
                  setState(() {
                    _esVirtual = value;
                  });
                },
              ),
              const SizedBox(height: 32),
              
              // Botones de acción
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFF4A90E2)),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Cancelar',
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF4A90E2),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          _saveActivity();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4A90E2),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Crear Actividad',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    int maxLines = 1,
    TextInputType? keyboardType,
    VoidCallback? onTap,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFF2A2A2A),
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey[400]),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
            errorStyle: const TextStyle(color: Colors.red),
          ),
          maxLines: maxLines,
          keyboardType: keyboardType,
          onTap: onTap,
          readOnly: onTap != null,
          validator: validator,
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: const Color(0xFF2A2A2A),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              dropdownColor: const Color(0xFF2A2A2A),
              style: const TextStyle(color: Colors.white),
              items: items.map((String item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(item),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[400],
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: const Color(0xFF4A90E2),
          ),
        ],
      ),
    );
  }

  void _selectDate() {
    showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    ).then((date) {
      if (date != null) {
        setState(() {
          _fechaController.text = '${date.day}/${date.month}/${date.year}';
        });
      }
    });
  }

  void _selectTime() {
    showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    ).then((time) {
      if (time != null) {
        setState(() {
          _horaController.text = '${time.hour}:${time.minute.toString().padLeft(2, '0')}';
        });
      }
    });
  }

  void _showPreviewDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: const Text(
          'Previsualización',
          style: TextStyle(color: Colors.white),
        ),
        content: const Text(
          '¿Deseas ver cómo se verá la actividad antes de crearla?',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar', style: TextStyle(color: Color(0xFF4A90E2))),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/previsualizacion_actividad');
            },
            child: const Text('Ver previsualización', style: TextStyle(color: Color(0xFF4A90E2))),
          ),
        ],
      ),
    );
  }

  void _saveActivity() {
    // Aquí iría la lógica para guardar la actividad
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Actividad creada exitosamente'),
        backgroundColor: Colors.green,
      ),
    );
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _descripcionController.dispose();
    _fechaController.dispose();
    _horaController.dispose();
    _duracionController.dispose();
    _cuposController.dispose();
    _lugarController.dispose();
    super.dispose();
  }
}
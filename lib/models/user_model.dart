class User {
  final String? id;
  final String nombres;
  final String apellidos;
  final String emailInst;
  final String? emailPers;
  final String idUpd;
  final String password;
  final String rol; // 'estudiante', 'psicologo', 'auxiliar'
  final DateTime? fechaCreacion;
  final DateTime? ultimaActualizacion;

  User({
    this.id,
    required this.nombres,
    required this.apellidos,
    required this.emailInst,
    this.emailPers,
    required this.idUpd,
    required this.password,
    required this.rol,
    this.fechaCreacion,
    this.ultimaActualizacion,
  });

  // Convertir a Map para MongoDB
  Map<String, dynamic> toMap() {
    return {
      '_id': id,
      'Nombres': nombres,
      'apellidos': apellidos,
      'email_inst': emailInst,
      'email_pers': emailPers,
      'id_upd': idUpd,
      'password': password,
      'rol': rol,
      'fechaCreacion': fechaCreacion?.toIso8601String(),
      'ultimaActualizacion': ultimaActualizacion?.toIso8601String(),
    };
  }

  // Crear desde Map de MongoDB
  factory User.fromMap(Map<String, dynamic> map) {
    print('🔄 User.fromMap: Iniciando mapeo desde MongoDB');
    print('📋 Mapa recibido: ${map.toString()}');
    print('🔍 Claves disponibles: ${map.keys.toList()}');
    
    // Validación específica del campo rol
    String rolValue = 'estudiante'; // valor por defecto
    if (map.containsKey('rol')) {
      rolValue = map['rol']?.toString() ?? 'estudiante';
      print('✅ Campo "rol" encontrado: "$rolValue" (tipo: ${map['rol'].runtimeType})');
    } else {
      print('⚠️ Campo "rol" NO encontrado en el mapa, usando valor por defecto');
    }
    
    final user = User(
      id: map['_id']?.toString(),
      nombres: map['Nombres'] ?? '',
      apellidos: map['apellidos'] ?? '',
      emailInst: map['email_inst'] ?? '',
      emailPers: map['email_pers'],
      idUpd: map['id_upd'] ?? '',
      password: map['password'] ?? '',
      rol: rolValue,
      fechaCreacion: map['fechaCreacion'] != null
          ? DateTime.parse(map['fechaCreacion'])
          : null,
      ultimaActualizacion: map['ultimaActualizacion'] != null
          ? DateTime.parse(map['ultimaActualizacion'])
          : null,
    );
    
    print('✅ User.fromMap: Objeto User creado exitosamente');
    print('📊 Usuario final: ${user.toString()}');
    return user;
  }

  // Crear copia con datos actualizados
  User copyWith({
    String? id,
    String? nombres,
    String? apellidos,
    String? emailInst,
    String? emailPers,
    String? idUpd,
    String? password,
    String? rol,
    DateTime? fechaCreacion,
    DateTime? ultimaActualizacion,
  }) {
    return User(
      id: id ?? this.id,
      nombres: nombres ?? this.nombres,
      apellidos: apellidos ?? this.apellidos,
      emailInst: emailInst ?? this.emailInst,
      emailPers: emailPers ?? this.emailPers,
      idUpd: idUpd ?? this.idUpd,
      password: password ?? this.password,
      rol: rol ?? this.rol,
      fechaCreacion: fechaCreacion ?? this.fechaCreacion,
      ultimaActualizacion: ultimaActualizacion ?? this.ultimaActualizacion,
    );
  }

  // Obtener nombre completo
  String get nombreCompleto => '$nombres $apellidos';

  @override
  String toString() {
    return 'User(id: $id, nombres: $nombres, apellidos: $apellidos, emailInst: $emailInst, idUpd: $idUpd, rol: $rol)';
  }
}
import 'package:mongo_dart/mongo_dart.dart';
import 'mongodb_config.dart';
import '../models/user_model.dart';

class DatabaseService {
  static Db? _db;
  static DbCollection? _usersCollection;

  // Inicializar conexión a la base de datos
  static Future<void> connect() async {
    try {
      _db = await Db.create(MongoDBConfig.connectionString);
      await _db!.open();
      _usersCollection = _db!.collection(MongoDBConfig.usersCollection);
      print('Conectado a MongoDB Atlas');
    } catch (e) {
      print('Error al conectar a MongoDB: $e');
      rethrow;
    }
  }

  // Verificar si está conectado
  static bool isConnected() {
    return _db?.state == State.OPEN;
  }

  // Cerrar conexión
  static Future<void> disconnect() async {
    if (_db != null && _db!.state == State.OPEN) {
      await _db!.close();
      print('Desconectado de MongoDB');
    }
  }

  // ==================== OPERACIONES DE USUARIOS ====================

  // Crear usuario
  static Future<String> createUser(User user) async {
    try {
      if (!isConnected()) {
        await connect();
      }

      final userMap = user.toMap();
      userMap.remove('_id'); // MongoDB genera el ID automáticamente
      userMap['fechaCreacion'] = DateTime.now().toIso8601String();
      userMap['ultimaActualizacion'] = DateTime.now().toIso8601String();

      final result = await _usersCollection!.insertOne(userMap);
      return result.id?.toString() ?? '';
    } catch (e) {
      print('Error al crear usuario: $e');
      rethrow;
    }
  }

  // Obtener usuario por ID
  static Future<User?> getUserById(String userId) async {
    try {
      if (!isConnected()) {
        await connect();
      }

      final ObjectId objectId = ObjectId.parse(userId);
      final userMap = await _usersCollection!.findOne(where.eq('_id', objectId));
      
      if (userMap != null) {
        return User.fromMap(userMap);
      }
      return null;
    } catch (e) {
      print('Error al obtener usuario por ID: $e');
      return null;
    }
  }

  // Obtener usuario por email
  static Future<User?> getUserByEmail(String email) async {
    try {
      if (!isConnected()) {
        await connect();
      }

      final userMap = await _usersCollection!.findOne(where.eq('email_inst', email));
      
      if (userMap != null) {
        return User.fromMap(userMap);
      }
      return null;
    } catch (e) {
      print('Error al obtener usuario por email: $e');
      return null;
    }
  }

  // Verificar credenciales de login
  static Future<User?> authenticateUser(String email, String password) async {
    final timestamp = DateTime.now().toIso8601String();
    try {
      print('\n=== DIAGNÓSTICO DE AUTENTICACIÓN MEJORADO ===');
      print('Timestamp: $timestamp');
      print('Email de búsqueda: "$email"');
      print('Longitud del email: ${email.length}');
      print('Contraseña proporcionada: "${'*' * password.length}" (longitud: ${password.length})');
      print('Estado de conexión BD: ${isConnected() ? "CONECTADO" : "DESCONECTADO"}');
      
      if (!isConnected()) {
        print('🔄 Conectando a la base de datos...');
        await connect();
        print('✅ Conexión establecida');
      }

      print('🔍 Ejecutando consulta en la colección "${_usersCollection?.collectionName}"...');
      print('📋 Criterios de búsqueda: email_inst="$email", password="$password"');
      
      // LOG ADICIONAL: Mostrar la consulta exacta que se ejecutará
      print('🔍 CONSTRUYENDO CONSULTA MONGODB:');
      print('   - Colección: ${_usersCollection?.collectionName}');
      print('   - Campo email_inst: "$email"');
      print('   - Campo password: "$password"');
      print('   - Tipo de consulta: findOne con AND lógico');
      
      final userMap = await _usersCollection!.findOne(
        where.eq('email_inst', email).eq('password', password)
      );
      
      print('📊 RESULTADO DE LA CONSULTA:');
      print('   - ¿Encontró usuario?: ${userMap != null}');
      if (userMap != null) {
        print('   - Campos encontrados: ${userMap.keys.toList()}');
        print('   - Todos los valores: ${userMap.toString()}');
      }
      
      if (userMap != null) {
        print('✅ USUARIO ENCONTRADO EN LA BASE DE DATOS');
        print('📊 Análisis detallado de datos recuperados:');
        print('   - ID: ${userMap['_id']} (tipo: ${userMap['_id'].runtimeType})');
        print('   - Nombres: "${userMap['Nombres']}"');
        print('   - Apellidos: "${userMap['apellidos']}"');
        print('   - Email institucional: "${userMap['email_inst']}"');
        print('   - Email personal: "${userMap['email_pers']}"');
        print('   - Rol desde BD: "${userMap['rol']}"');
        print('   - Tipo de dato del rol: ${userMap['rol'].runtimeType}');
        print('   - Longitud del rol: ${userMap['rol']?.length ?? "null"}');
        
        // Análisis de caracteres del rol
        if (userMap['rol'] != null) {
          String rolStr = userMap['rol'].toString();
          print('   - Códigos ASCII del rol: ${rolStr.codeUnits}');
          print('   - Rol en minúsculas: "${rolStr.toLowerCase()}"');
          print('   - Rol con trim(): "${rolStr.trim()}"');
          print('   - Rol normalizado completo: "${rolStr.trim().toLowerCase()}"');
        }
        
        print('🔄 Creando objeto User desde mapa...');
        final user = User.fromMap(userMap);
        print('✅ Objeto User creado exitosamente');
        print('📋 Datos del objeto User:');
        print('   - Nombre completo: "${user.nombreCompleto}"');
        print('   - Rol después de fromMap: "${user.rol}"');
        print('   - Tipo de dato del rol en User: ${user.rol.runtimeType}');
        print('   - Longitud del rol en User: ${user.rol.length}');
        
        // Validación adicional del rol
        String rolNormalizado = user.rol.trim().toLowerCase();
        print('🔍 VALIDACIÓN DE ROL:');
        print('   - ¿Es "psicologo"? ${rolNormalizado == "psicologo"}');
        print('   - ¿Es "auxiliar"? ${rolNormalizado == "auxiliar"}');
        print('   - ¿Es "estudiante"? ${rolNormalizado == "estudiante"}');
        print('   - ¿Contiene "psicologo"? ${rolNormalizado.contains("psicologo")}');
        print('   - ¿Contiene "auxiliar"? ${rolNormalizado.contains("auxiliar")}');
        print('   - ¿Contiene "estudiante"? ${rolNormalizado.contains("estudiante")}');
        
        print('=== FIN DIAGNÓSTICO BD - ÉXITO ===\n');
        return user;
      } else {
        print('❌ USUARIO NO ENCONTRADO EN LA BASE DE DATOS');
        print('🔍 Posibles causas:');
        print('   - Email incorrecto o no registrado');
        print('   - Contraseña incorrecta');
        print('   - Problema de mayúsculas/minúsculas en los campos');
        print('   - Espacios extra en email o contraseña');
        
        // Intentar búsqueda solo por email para verificar si el usuario existe
        print('🔍 Verificando si el email existe en la BD...');
        final emailCheck = await _usersCollection!.findOne(where.eq('email_inst', email));
        if (emailCheck != null) {
          print('⚠️ Email encontrado pero contraseña incorrecta');
          print('   - Usuario: ${emailCheck['Nombres']} ${emailCheck['apellidos']}');
          print('   - Rol: ${emailCheck['rol']}');
        } else {
          print('❌ Email no encontrado en la base de datos');
        }
        
        print('=== FIN DIAGNÓSTICO BD - SIN RESULTADOS ===\n');
      }
      return null;
    } catch (e) {
      print('❌ ERROR CRÍTICO AL AUTENTICAR USUARIO');
      print('📋 Detalles del error:');
      print('   - Tipo de error: ${e.runtimeType}');
      print('   - Mensaje: $e');
      print('   - Stack trace: ${StackTrace.current}');
      print('   - Timestamp del error: $timestamp');
      print('   - Email intentado: "$email"');
      print('   - Estado conexión BD: ${isConnected() ? "CONECTADO" : "DESCONECTADO"}');
      print('=== FIN DIAGNÓSTICO BD - ERROR ===\n');
      return null;
    }
  }

  // Actualizar usuario
  static Future<bool> updateUser(User user) async {
    try {
      if (!isConnected()) {
        await connect();
      }

      if (user.id == null) return false;

      final objectId = ObjectId.parse(user.id!);
      final userMap = user.toMap();
      userMap['ultimaActualizacion'] = DateTime.now().toIso8601String();
      userMap.remove('_id'); // No actualizar el ID

      final result = await _usersCollection!.updateOne(
        where.eq('_id', objectId),
        modify.set('Nombres', userMap['Nombres'])
              .set('apellidos', userMap['apellidos'])
              .set('email_inst', userMap['email_inst'])
              .set('email_pers', userMap['email_pers'])
              .set('id_upd', userMap['id_upd'])
              .set('password', userMap['password'])
              .set('rol', userMap['rol'])
              .set('ultimaActualizacion', userMap['ultimaActualizacion'])
      );

      return result.isSuccess;
    } catch (e) {
      print('Error al actualizar usuario: $e');
      return false;
    }
  }

  // Eliminar usuario
  static Future<bool> deleteUser(String userId) async {
    try {
      if (!isConnected()) {
        await connect();
      }

      final objectId = ObjectId.parse(userId);
      final result = await _usersCollection!.deleteOne(where.eq('_id', objectId));
      
      return result.isSuccess;
    } catch (e) {
      print('Error al eliminar usuario: $e');
      return false;
    }
  }

  // Verificar si email ya existe
  static Future<bool> emailExists(String email) async {
    try {
      if (!isConnected()) {
        await connect();
      }

      final count = await _usersCollection!.count(where.eq('email_inst', email));
      return count > 0;
    } catch (e) {
      print('Error al verificar email: $e');
      return false;
    }
  }

  // Obtener todos los usuarios (para administración)
  static Future<List<User>> getAllUsers() async {
    try {
      if (!isConnected()) {
        await connect();
      }

      final userList = await _usersCollection!.find().toList();
      return userList.map((userMap) => User.fromMap(userMap)).toList();
    } catch (e) {
      print('Error al obtener todos los usuarios: $e');
      return [];
    }
  }
}
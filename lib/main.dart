import 'package:flutter/material.dart';
import 'services/database_service.dart';
import 'models/user_model.dart';
import 'feed_screen.dart';
import 'citas_screen.dart';
import 'ayudas_screen.dart';
import 'seguimiento_screen.dart';
import 'sos_screen.dart';
import 'perfil_screen.dart';
import 'main_psicologos_screen.dart';
import 'main_auxiliares_screen.dart';
import 'nueva_actividad_screen.dart';
import 'previsualizacion_actividad_screen.dart';
import 'solicitud_tramites_screen.dart';
import 'solicitudes_estudiantes_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.blue,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/nueva_actividad': (context) => const NuevaActividadScreen(),
        '/previsualizacion_actividad': (context) => const PrevisualizacionActividadScreen(),
        '/solicitud_tramites': (context) => const SolicitudTramitesScreen(),
        '/solicitudes_estudiantes': (context) => const SolicitudesEstudiantesScreen(),
      },
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  /// Función de normalización de roles para hacer la comparación más robusta
  /// Convierte a minúsculas, elimina espacios y caracteres especiales, y normaliza acentos
  String _normalizarRol(String rol) {
    // Eliminar espacios en blanco al inicio y final
    String rolNormalizado = rol.trim();
    
    // Convertir a minúsculas
    rolNormalizado = rolNormalizado.toLowerCase();
    
    // Eliminar espacios múltiples dentro del texto
    rolNormalizado = rolNormalizado.replaceAll(RegExp(r'\s+'), ' ');
    
    // Normalizar caracteres con acentos (á -> a, é -> e, etc.)
    const Map<String, String> acentos = {
      'á': 'a', 'é': 'e', 'í': 'i', 'ó': 'o', 'ú': 'u',
      'à': 'a', 'è': 'e', 'ì': 'i', 'ò': 'o', 'ù': 'u',
      'ä': 'a', 'ë': 'e', 'ï': 'i', 'ö': 'o', 'ü': 'u',
      'â': 'a', 'ê': 'e', 'î': 'i', 'ô': 'o', 'û': 'u',
      'ã': 'a', 'õ': 'o', 'ñ': 'n',
    };
    
    rolNormalizado = rolNormalizado.replaceAllMapped(
      RegExp(r'[áéíóúàèìòùäëïöüâêîôûãõñ]'),
      (match) => acentos[match.group(0)] ?? match.group(0)!,
    );
    
    return rolNormalizado;
  }

  Future<void> _login() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor ingresa email y contraseña'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (!mounted) return; // Verificar que el widget aún esté montado

    setState(() {
      _isLoading = true;
    });

    try {
      // Conectar a la base de datos y autenticar usuario
      final user = await DatabaseService.authenticateUser(
        _emailController.text.trim(),
        _passwordController.text,
      );

      if (user != null) {
        // Login exitoso
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('¡Bienvenido ${user.nombreCompleto}!'),
              backgroundColor: Colors.green,
            ),
          );
        }

        // Redirigir según el rol del usuario con lógica de comparación mejorada
        final rolOriginal = user.rol;
        final rolNormalizado = _normalizarRol(rolOriginal);
        
        print('=== DIAGNÓSTICO COMPLETO DE AUTENTICACIÓN ==='); // LOG
        print('Usuario autenticado: ${user.nombreCompleto}'); // LOG
        print('Rol original: "$rolOriginal"'); // LOG
        print('Rol normalizado: "$rolNormalizado"'); // LOG
        print('Longitud del rol: ${rolOriginal.length}'); // LOG
        print('Tipo de dato del rol: ${rolOriginal.runtimeType}'); // LOG
        
        // Análisis detallado de caracteres del rol original
        print('🔍 ANÁLISIS DETALLADO DEL ROL:');
        for (int i = 0; i < rolOriginal.length; i++) {
          print('   - Carácter[$i]: "${rolOriginal[i]}" (ASCII: ${rolOriginal.codeUnits[i]})');
        }
        
        // Pruebas de comparación
        print('🧪 PRUEBAS DE COMPARACIÓN:');
        print('   - "psicologo" == rolNormalizado: ${"psicologo" == rolNormalizado}');
        print('   - "auxiliar" == rolNormalizado: ${"auxiliar" == rolNormalizado}');
        print('   - "estudiante" == rolNormalizado: ${"estudiante" == rolNormalizado}');
        print('   - rolNormalizado.contains("psicologo"): ${rolNormalizado.contains("psicologo")}');
        print('   - rolNormalizado.contains("auxiliar"): ${rolNormalizado.contains("auxiliar")}');
        print('   - rolNormalizado.contains("estudiante"): ${rolNormalizado.contains("estudiante")}');
        
        // Validación robusta de roles usando comparación insensible a mayúsculas/minúsculas
        // y caracteres especiales
        if (rolNormalizado == 'psicologo') {
          print('✅ Rol coincide con "psicologo". Redirigiendo a la pantalla de Psicólogo.'); // LOG
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => MainPsicologosScreen(user: user),
            ),
          );
        } else if (rolNormalizado == 'auxiliar') {
          print('✅ Rol coincide con "auxiliar". Redirigiendo a la pantalla de Auxiliar.'); // LOG
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => MainAuxiliaresScreen(user: user),
            ),
          );
        } else if (rolNormalizado == 'estudiante') {
          print('✅ Rol coincide con "estudiante". Redirigiendo a la pantalla principal.'); // LOG
          // Estudiantes van al feed principal
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => MainScreen(user: user)),
          );
        } else {
          print('❌ Rol NO coincide con ningún rol conocido.'); // LOG
          print('Roles esperados: "psicologo", "auxiliar", "estudiante"'); // LOG
          print('Rol recibido: "$rolNormalizado"'); // LOG
          print('Redirigiendo a la pantalla principal por defecto.'); // LOG
          // Roles no reconocidos van al feed principal por seguridad
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => MainScreen(user: user)),
          );
        }
        print('=== FIN DIAGNÓSTICO ==='); // LOG
      } else {
        // Credenciales incorrectas
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Email o contraseña incorrectos'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error de conexión: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Text(
                'Iniciar Sesión',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Bienvenido de nuevo',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
              const SizedBox(height: 48),
              TextField(
                controller: _emailController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey[800],
                  hintText: 'Correo electrónico o nombre de usuario',
                  hintStyle: TextStyle(color: Colors.grey[400]),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _passwordController,
                obscureText: true,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey[800],
                  hintText: 'Contraseña',
                  hintStyle: TextStyle(color: Colors.grey[400]),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: const Text(
                    '¿Olvidaste tu contraseña?',
                    style: TextStyle(color: Colors.blue),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _isLoading ? null : _login,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Text(
                        'Iniciar Sesión',
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  final User user;
  const MainScreen({super.key, required this.user});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  late List<Widget> _widgetOptions;

  @override
  void initState() {
    super.initState();
    _widgetOptions = <Widget>[
      const FeedScreen(),
      const CitasScreen(),
      const AyudasScreen(),
      const SeguimientoScreen(),
      const SosScreen(),
      PerfilScreen(user: widget.user),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: _widgetOptions.elementAt(_selectedIndex)),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 10,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: BottomNavigationBar(
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Feed'),
              BottomNavigationBarItem(
                icon: Icon(Icons.calendar_today),
                label: 'Citas',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.attach_money),
                label: 'Ayudas',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.show_chart),
                label: 'Seguimiento',
              ),
              BottomNavigationBarItem(icon: Icon(Icons.sos), label: 'SOS'),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'Perfil',
              ),
            ],
            currentIndex: _selectedIndex,
            selectedItemColor: Colors.blue,
            unselectedItemColor: Colors.grey,
            onTap: _onItemTapped,
            backgroundColor: Colors.transparent,
            type: BottomNavigationBarType.fixed,
            elevation: 0,
            selectedFontSize: 10,
            unselectedFontSize: 10,
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bienestar_a_la_mano/models/user_model.dart';
import 'package:bienestar_a_la_mano/perfil_screen.dart';
import 'package:bienestar_a_la_mano/perfil_psicologos_screen.dart';
import 'package:bienestar_a_la_mano/perfil_auxiliares_screen.dart';

void main() {
  group('Pruebas de Integración - Flujo de Login y Perfiles', () {
    testWidgets('Debe mostrar nombre y correo en perfil de estudiante', (
      WidgetTester tester,
    ) async {
      // Crear un usuario de prueba
      final testUser = User(
        nombres: 'Juan',
        apellidos: 'Pérez',
        emailInst: 'juan.perez@upb.edu.co',
        idUpd: '123456',
        password: 'password123',
        rol: 'estudiante',
      );

      // Construir la aplicación con el usuario de prueba
      await tester.pumpWidget(MaterialApp(home: PerfilScreen(user: testUser)));

      // Verificar que el nombre se muestra correctamente
      expect(find.text('Juan Pérez'), findsOneWidget);

      // Verificar que el correo se muestra correctamente
      expect(find.text('juan.perez@upb.edu.co'), findsOneWidget);
    });

    testWidgets('Debe mostrar nombre y correo en perfil de psicólogo', (
      WidgetTester tester,
    ) async {
      // Crear un usuario de prueba
      final testUser = User(
        nombres: 'Ana María',
        apellidos: 'López',
        emailInst: 'ana.lopez@upb.edu.co',
        idUpd: '789012',
        password: 'password123',
        rol: 'psicologo',
      );

      // Construir la aplicación con el usuario de prueba
      await tester.pumpWidget(
        MaterialApp(home: PerfilPsicologosScreen(user: testUser)),
      );

      // Verificar que el nombre se muestra correctamente
      expect(find.text('Ana María López'), findsOneWidget);

      // Verificar que el correo se muestra correctamente
      expect(find.text('ana.lopez@upb.edu.co'), findsOneWidget);
    });

    testWidgets('Debe mostrar nombre y correo en perfil de auxiliar', (
      WidgetTester tester,
    ) async {
      // Crear un usuario de prueba
      final testUser = User(
        nombres: 'Carlos Andrés',
        apellidos: 'Martínez',
        emailInst: 'carlos.martinez@upb.edu.co',
        idUpd: '345678',
        password: 'password123',
        rol: 'auxiliar',
      );

      // Construir la aplicación con el usuario de prueba
      await tester.pumpWidget(
        MaterialApp(home: PerfilAuxiliaresScreen(user: testUser)),
      );

      // Verificar que el nombre se muestra correctamente
      expect(find.text('Carlos Andrés Martínez'), findsOneWidget);

      // Verificar que el correo se muestra correctamente
      expect(find.text('carlos.martinez@upb.edu.co'), findsOneWidget);
    });
  });
}

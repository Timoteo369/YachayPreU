import 'dart:async';

import 'package:yachay_preu/features/acceso/dominio/usuario.dart';
import 'package:yachay_preu/features/acceso/presentacion/sesion.dart';
import 'package:yachay_preu/app/navegacion.dart';

import 'dobles.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yachay_preu/app/aplicacion.dart';
import 'package:yachay_preu/app/ruta.dart';
import 'package:yachay_preu/l10n/generado/textos.dart';

Future<void> abrir(
  WidgetTester tester, {
  Size tamano = const Size(390, 844),
  double escala = 1,
  IdentidadPrueba? auth,
  PerfilesPrueba? perfiles,
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = tamano;
  tester.platformDispatcher.textScaleFactorTestValue = escala;
  addTearDown(() {
    tester.view.reset();
    tester.platformDispatcher.clearTextScaleFactorTestValue();
  });
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        autenticacionProvider.overrideWithValue(auth ?? IdentidadPrueba()),
        perfilesProvider.overrideWithValue(perfiles ?? PerfilesPrueba()),
      ],
      child: const YachayPreU(),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> tocar(WidgetTester tester, Finder buscador) async {
  await tester.ensureVisible(buscador);
  await tester.pumpAndSettle();
  await tester.tap(buscador);
  await tester.pumpAndSettle();
}

Future<void> escribir(WidgetTester tester, int indice, String valor) async {
  final campo = find.byType(TextFormField).at(indice);
  await tester.ensureVisible(campo);
  await tester.enterText(campo, valor);
  await tester.pumpAndSettle();
}

String ruta(WidgetTester tester) =>
    GoRouterState.of(tester.element(find.byType(Scaffold))).name!;

void main() {
  testWidgets(
    'Una cuenta privilegiada restaurada no se sustituye al recuperar un perfil',
    (tester) async {
      final datos = PerfilesPrueba();
      await abrir(
        tester,
        auth: IdentidadPrueba()..uid = 'restaurado',
        perfiles: datos,
      );
      expect(ruta(tester), Ruta.espera.name);
      datos.usuarios['restaurado'] = const Usuario(
        'restaurado',
        'Original',
        Rol.administrador,
      );
      await tester.enterText(find.byType(TextField), 'Nuevo');
      await tester.pumpAndSettle();
      await tocar(tester, find.text('Guardar perfil'));
      expect(datos.usuarios['restaurado']!.alias, 'Original');
      expect(ruta(tester), Ruta.admin.name);
    },
  );
  testWidgets('Error de red conserva el correo para reintentar el acceso', (
    tester,
  ) async {
    final auth = IdentidadPrueba()..fallo = Fallo.red;
    final datos = PerfilesPrueba()
      ..usuarios['actual'] = const Usuario('actual', 'Alias', Rol.estudiante);
    await abrir(tester, auth: auth, perfiles: datos);
    await tocar(tester, find.text('Comenzar'));
    await escribir(tester, 0, 'prueba@example.org');
    await escribir(tester, 1, 'prueba123');
    await tocar(tester, find.text('Iniciar sesión'));
    expect(find.textContaining('Comprueba tu conexión'), findsOneWidget);
    expect(find.text('prueba@example.org'), findsOneWidget);
    auth.fallo = null;
    await tocar(tester, find.text('Iniciar sesión'));
    expect(ruta(tester), Ruta.inicio.name);
  });

  testWidgets(
    'Fallo tras crear cuenta impide entrar y conserva el UID para completar el perfil',
    (tester) async {
      final auth = IdentidadPrueba();
      final datos = PerfilesPrueba()..fallaCreacion = true;
      await abrir(tester, auth: auth, perfiles: datos);
      await tocar(tester, find.text('Comenzar'));
      await tocar(tester, find.text('Crear cuenta'));
      for (final (i, v) in [
        'Alias',
        'prueba@example.org',
        'ejemplo123',
        'ejemplo123',
      ].indexed) {
        await escribir(tester, i, v);
      }
      await tocar(tester, find.byType(Checkbox));
      await tocar(tester, find.text('Registrarme'));
      expect(ruta(tester), Ruta.espera.name);
      expect(find.text('Completa tu perfil'), findsOneWidget);
      expect(datos.usuarios, isEmpty);
      datos.fallaCreacion = false;
      await tester.enterText(find.byType(TextField), 'Alias');
      await tester.pumpAndSettle();
      await tocar(tester, find.text('Guardar perfil'));
      expect(auth.registros, 1);
      expect(datos.usuarios['nuevo']!.alias, 'Alias');
      expect(ruta(tester), Ruta.inicio.name);
    },
  );
  testWidgets('Un UID incongruente bloquea la sesión y permite salir', (
    tester,
  ) async {
    final datos = PerfilesPrueba()
      ..usuarios['uno'] = const Usuario('otro', 'Privado', Rol.administrador);
    await abrir(tester, auth: IdentidadPrueba()..uid = 'uno', perfiles: datos);
    expect(ruta(tester), Ruta.espera.name);
    expect(find.text('Privado'), findsNothing);
    await tocar(tester, find.text('Cerrar sesión'));
    expect(ruta(tester), Ruta.bienvenida.name);
  });
  testWidgets('El cierre de sesión borra la vista de perfil y bloquea volver', (
    tester,
  ) async {
    final datos = PerfilesPrueba()
      ..usuarios['uno'] = const Usuario(
        'uno',
        'Cuenta anterior',
        Rol.estudiante,
      );
    final auth = IdentidadPrueba()..uid = 'uno';
    await abrir(tester, auth: auth, perfiles: datos);
    await tocar(tester, find.text('Mi perfil'));
    expect(find.text('Cuenta anterior'), findsOneWidget);
    auth.cambiar(null);
    await tester.pumpAndSettle();
    expect(find.text('Cuenta anterior'), findsNothing);
    GoRouter.of(tester.element(find.byType(Scaffold))).go('/perfil');
    await tester.pumpAndSettle();
    expect(ruta(tester), Ruta.bienvenida.name);
  });

  testWidgets('Registro válido, bloqueo de doble envío y salida', (
    tester,
  ) async {
    final auth = IdentidadPrueba()..espera = Completer<void>();
    final datos = PerfilesPrueba();
    await abrir(tester, auth: auth, perfiles: datos);
    await tocar(tester, find.text('Comenzar'));
    await tocar(tester, find.text('Crear cuenta'));
    for (final (i, v) in [
      'Alias',
      'prueba@example.org',
      'ejemplo123',
      'ejemplo123',
    ].indexed) {
      await escribir(tester, i, v);
    }
    await tocar(tester, find.byType(Checkbox));
    await tester.tap(find.text('Registrarme'));
    await tester.pump();
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNull,
    );
    auth.espera!.complete();
    await tester.pumpAndSettle();
    expect(auth.registros, 1);
    expect(datos.usuarios['nuevo']!.rol, Rol.estudiante);
    expect(ruta(tester), Ruta.inicio.name);
    await tocar(tester, find.text('Mi perfil'));
    await tocar(tester, find.text('Cerrar sesión'));
    expect(auth.uid, isNull);
    expect(ruta(tester), Ruta.bienvenida.name);
  });
  testWidgets('Inicio válido y bloqueo del acceso directo al panel', (
    tester,
  ) async {
    final datos = PerfilesPrueba()
      ..usuarios['actual'] = const Usuario('actual', 'Alias', Rol.estudiante);
    await abrir(tester, perfiles: datos);
    await tocar(tester, find.text('Comenzar'));
    await escribir(tester, 0, 'estudiante@example.org');
    await escribir(tester, 1, 'ejemplo123');
    await tocar(tester, find.text('Iniciar sesión'));
    expect(ruta(tester), Ruta.inicio.name);
    GoRouter.of(tester.element(find.byType(Scaffold))).go('/admin');
    await tester.pumpAndSettle();
    expect(ruta(tester), Ruta.inicio.name);
  });
  testWidgets('Sesión restaurada con rol privilegiado lleva al panel', (
    tester,
  ) async {
    final datos = PerfilesPrueba()
      ..usuarios['restaurado'] = const Usuario(
        'restaurado',
        'Alias',
        Rol.administrador,
      );
    await abrir(
      tester,
      auth: IdentidadPrueba()..uid = 'restaurado',
      perfiles: datos,
    );
    expect(ruta(tester), Ruta.admin.name);
    expect(find.text('Panel administrador'), findsOneWidget);
  });
  testWidgets('Perfil ausente tras fallo parcial admite reintento seguro', (
    tester,
  ) async {
    final datos = PerfilesPrueba()..fallaCreacion = true;
    final auth = IdentidadPrueba()..uid = 'parcial';
    await abrir(tester, auth: auth, perfiles: datos);
    expect(ruta(tester), Ruta.espera.name);
    await tester.enterText(find.byType(TextField), 'Alias');
    await tester.pumpAndSettle();
    await tocar(tester, find.text('Guardar perfil'));
    expect(find.textContaining('No se pudo completar'), findsOneWidget);
    expect(ruta(tester), Ruta.espera.name);
    datos.fallaCreacion = false;
    await tocar(tester, find.text('Guardar perfil'));
    expect(auth.registros, 0);
    expect(datos.usuarios['parcial']!.rol, Rol.estudiante);
    expect(ruta(tester), Ruta.inicio.name);
  });
  testWidgets('Error al obtener perfil bloquea contenido hasta reintentar', (
    tester,
  ) async {
    final datos = PerfilesPrueba()..fallaLectura = true;
    await abrir(tester, auth: IdentidadPrueba()..uid = 'uno', perfiles: datos);
    expect(find.textContaining('No se pudo verificar'), findsOneWidget);
    datos.fallaLectura = false;
    datos.usuarios['uno'] = const Usuario('uno', 'Alias', Rol.estudiante);
    await tocar(tester, find.text('Reintentar'));
    expect(ruta(tester), Ruta.inicio.name);
  });
  test('La guarda protege las tres rutas privadas durante la restauración y al salir', () {
    for (final ruta in ['/inicio', '/perfil', '/admin']) {
      expect(proteger(Estado.carga, ruta), '/espera');
      expect(proteger(Estado.incompleto, ruta), '/espera');
      expect(proteger(Estado.error, ruta), '/espera');
      expect(proteger(Estado.publico, ruta), '/');
    }
  });

  testWidgets('Bienvenida y retorno con la navegación del sistema', (
    tester,
  ) async {
    await abrir(tester);
    expect(find.text('YachayPreU'), findsOneWidget);
    expect(ruta(tester), Ruta.bienvenida.name);
    await tocar(tester, find.text('Comenzar'));
    expect(ruta(tester), Ruta.login.name);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(ruta(tester), Ruta.bienvenida.name);
  });

  testWidgets('Registro y recuperación vuelven al mismo formulario de acceso', (
    tester,
  ) async {
    await abrir(tester);
    await tocar(tester, find.text('Comenzar'));
    await escribir(tester, 0, 'estudiante@ejemplo.com');
    await tocar(tester, find.text('Crear cuenta'));
    expect(ruta(tester), Ruta.registro.name);
    await tocar(tester, find.text('Inicia sesión'));
    expect(find.text('estudiante@ejemplo.com'), findsOneWidget);
    await tocar(tester, find.text('¿Olvidaste tu contraseña?'));
    expect(ruta(tester), Ruta.recuperar.name);
    await tocar(tester, find.byType(BackButton));
    expect(find.text('estudiante@ejemplo.com'), findsOneWidget);
    expect(ruta(tester), Ruta.login.name);
  });

  testWidgets('Acceso valida campos y rechaza credenciales incorrectas', (
    tester,
  ) async {
    await abrir(tester, auth: IdentidadPrueba()..fallo = Fallo.credenciales);
    await tocar(tester, find.text('Comenzar'));
    await tocar(tester, find.text('Iniciar sesión'));
    expect(find.text('Completa este campo.'), findsNWidgets(2));
    await escribir(tester, 0, 'correo@');
    expect(find.text('Ingresa un correo válido.'), findsOneWidget);
    await escribir(tester, 0, 'persona@ejemplo.com');
    await escribir(tester, 1, 'claveEjemplo');
    await tocar(tester, find.text('Iniciar sesión'));
    expect(find.textContaining('Revisa tus credenciales'), findsOneWidget);
    expect(ruta(tester), Ruta.login.name);
    await escribir(tester, 0, 'otro@ejemplo.com');
    expect(find.textContaining('Revisa tus credenciales'), findsNothing);
  });

  testWidgets('Registro valida y permite corregir un registro rechazado', (
    tester,
  ) async {
    await abrir(tester, auth: IdentidadPrueba()..fallo = Fallo.registro);
    await tocar(tester, find.text('Comenzar'));
    await tocar(tester, find.text('Crear cuenta'));
    await tocar(tester, find.byTooltip('Términos y privacidad'));
    expect(find.textContaining('pendientes de publicación'), findsOneWidget);
    await tocar(tester, find.text('Cerrar'));
    await escribir(tester, 0, '   ');
    await escribir(tester, 1, 'estudiante@ejemplo.com');
    await escribir(tester, 2, 'abc');
    await escribir(tester, 3, 'otra');
    await tocar(tester, find.text('Registrarme'));
    expect(find.text('Completa este campo.'), findsOneWidget);
    expect(find.text('Usa al menos 8 caracteres.'), findsOneWidget);
    expect(find.text('Las contraseñas no coinciden.'), findsOneWidget);
    expect(find.textContaining('Debes aceptar'), findsOneWidget);
    await escribir(tester, 0, 'Estudiante');
    await escribir(tester, 2, 'abc12345');
    await escribir(tester, 3, 'abc12345');
    await tocar(tester, find.byType(Checkbox));
    await tocar(tester, find.text('Registrarme'));
    expect(find.textContaining('No se pudo registrar'), findsOneWidget);
    expect(ruta(tester), Ruta.registro.name);
    await escribir(tester, 2, 'otra1234');
    expect(find.text('Las contraseñas no coinciden.'), findsOneWidget);
  });

  testWidgets('La visibilidad de cada contraseña es independiente', (
    tester,
  ) async {
    await abrir(tester);
    await tocar(tester, find.text('Comenzar'));
    await tocar(tester, find.text('Crear cuenta'));
    bool oculta(int i) => tester
        .widget<EditableText>(find.byType(EditableText).at(i))
        .obscureText;
    expect(oculta(2), isTrue);
    await tocar(tester, find.byTooltip('Mostrar contraseña'));
    expect(oculta(2), isFalse);
    expect(oculta(3), isTrue);
    await tocar(tester, find.byTooltip('Ocultar contraseña'));
    expect(oculta(2), isTrue);
  });

  testWidgets('Recuperación solicita instrucciones sin revelar cuentas', (
    tester,
  ) async {
    final identidad = IdentidadPrueba();
    await abrir(tester, auth: identidad);
    await tocar(tester, find.text('Comenzar'));
    await tocar(tester, find.text('¿Olvidaste tu contraseña?'));
    await escribir(tester, 0, 'invalido');
    await tocar(tester, find.text('Enviar instrucciones'));
    expect(find.text('Ingresa un correo válido.'), findsOneWidget);
    await escribir(tester, 0, 'persona@ejemplo.com');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(identidad.destino, 'persona@ejemplo.com');
    expect(find.textContaining('Si existe una cuenta'), findsOneWidget);
    expect(find.text('persona@ejemplo.com'), findsOneWidget);
  });

  testWidgets('Quechua pendiente y locales desconocidos usan español', (
    tester,
  ) async {
    for (final idioma in ['qu_PE', 'de_DE']) {
      tester.platformDispatcher.localeTestValue = Locale(
        idioma.split('_').first,
        idioma.split('_').last,
      );
      addTearDown(tester.platformDispatcher.clearLocaleTestValue);
      await abrir(tester);
      final contexto = tester.element(find.byType(Scaffold));
      expect(Localizations.localeOf(contexto).languageCode, 'es');
      expect(MaterialLocalizations.of(contexto).backButtonTooltip, 'Atrás');
      expect(Textos.of(contexto).comenzar, 'Comenzar');
    }
  });

  testWidgets('Las cuatro rutas admiten 320 × 480, teclado y texto al 200 %', (
    tester,
  ) async {
    await abrir(tester, tamano: const Size(320, 480), escala: 2);
    await tocar(tester, find.text('Comenzar'));
    await tocar(tester, find.text('Crear cuenta'));
    tester.view.viewInsets = const FakeViewPadding(bottom: 200);
    await tester.pumpAndSettle();
    await escribir(tester, 3, 'ejemplo');
    await tocar(tester, find.text('Registrarme'));
    expect(find.textContaining('Debes aceptar'), findsOneWidget);
    await tocar(tester, find.byType(BackButton));
    await tocar(tester, find.text('¿Olvidaste tu contraseña?'));
    await tocar(tester, find.text('Enviar instrucciones'));
    expect(find.text('Completa este campo.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Objetivos táctiles y etiquetas de los flujos de acceso', (
    tester,
  ) async {
    final semantica = tester.ensureSemantics();
    try {
      await abrir(tester);
      for (final accion in [
        'Comenzar',
        'Crear cuenta',
        'Inicia sesión',
        '¿Olvidaste tu contraseña?',
      ]) {
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await tocar(tester, find.text(accion));
      }
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    } finally {
      semantica.dispose();
    }
  });
}

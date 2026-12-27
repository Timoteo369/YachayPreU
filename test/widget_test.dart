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
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = tamano;
  tester.platformDispatcher.textScaleFactorTestValue = escala;
  addTearDown(() {
    tester.view.reset();
    tester.platformDispatcher.clearTextScaleFactorTestValue();
  });
  await tester.pumpWidget(const ProviderScope(child: YachayPreU()));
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

  testWidgets('Acceso valida campos y no crea una sesión con datos correctos', (
    tester,
  ) async {
    await abrir(tester);
    await tocar(tester, find.text('Comenzar'));
    await tocar(tester, find.text('Iniciar sesión'));
    expect(find.text('Completa este campo.'), findsNWidgets(2));
    await escribir(tester, 0, 'correo@');
    expect(find.text('Ingresa un correo válido.'), findsOneWidget);
    await escribir(tester, 0, 'persona@ejemplo.com');
    await escribir(tester, 1, 'claveEjemplo');
    await tocar(tester, find.text('Iniciar sesión'));
    expect(find.textContaining('No se abrió ninguna sesión'), findsOneWidget);
    expect(ruta(tester), Ruta.login.name);
    await escribir(tester, 0, 'otro@ejemplo.com');
    expect(find.textContaining('No se abrió ninguna sesión'), findsNothing);
  });

  testWidgets(
    'Registro comprueba clave, confirmación, aviso y consentimiento',
    (tester) async {
      await abrir(tester);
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
      expect(find.textContaining('No se creó ninguna cuenta'), findsOneWidget);
      expect(ruta(tester), Ruta.registro.name);
      await escribir(tester, 2, 'otra1234');
      expect(find.text('Las contraseñas no coinciden.'), findsOneWidget);
    },
  );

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

  testWidgets('Recuperación conserva el correo y aclara que no se envió', (
    tester,
  ) async {
    await abrir(tester);
    await tocar(tester, find.text('Comenzar'));
    await tocar(tester, find.text('¿Olvidaste tu contraseña?'));
    await escribir(tester, 0, 'invalido');
    await tocar(tester, find.text('Enviar instrucciones'));
    expect(find.text('Ingresa un correo válido.'), findsOneWidget);
    await escribir(tester, 0, 'persona@ejemplo.com');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.textContaining('No se envió ningún correo'), findsOneWidget);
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

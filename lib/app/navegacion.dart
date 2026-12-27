import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../features/acceso/presentacion/bienvenida.dart';
import '../features/acceso/presentacion/formulario_acceso.dart';
import '../features/acceso/presentacion/panel.dart';
import '../features/acceso/presentacion/sesion.dart';
import 'ruta.dart';

String? proteger(Estado estado, String ruta) {
  final publica = const {
    '/',
    '/login',
    '/login/registro',
    '/login/recuperar',
  }.contains(ruta);
  return switch (estado) {
    Estado.carga ||
    Estado.error ||
    Estado.incompleto => ruta == '/espera' ? null : '/espera',
    Estado.publico => publica ? null : '/',
    Estado.estudiante =>
      ruta == '/inicio' || ruta == '/perfil' ? null : '/inicio',
    Estado.administrador =>
      ruta == '/admin' || ruta == '/perfil' ? null : '/admin',
  };
}

final navegacionProvider = Provider<GoRouter>((ref) {
  final cambios = ValueNotifier(0);
  ref.listen(sesionProvider, (_, _) => cambios.value++);
  final router = GoRouter(
    refreshListenable: cambios,
    redirect: (_, state) => proteger(ref.read(sesionProvider), state.uri.path),
    routes: [
      for (final ruta in [Ruta.espera, Ruta.inicio, Ruta.admin, Ruta.perfil])
        GoRoute(
          path: '/${ruta.name}',
          name: ruta.name,
          builder: (_, _) => const Panel(),
        ),
      GoRoute(
        path: '/',
        name: Ruta.bienvenida.name,
        builder: (_, _) => const Bienvenida(),
        routes: [
          GoRoute(
            path: 'login',
            name: Ruta.login.name,
            builder: (_, _) => const FormularioAcceso.login(),
            routes: [
              GoRoute(
                path: 'registro',
                name: Ruta.registro.name,
                builder: (_, _) => const FormularioAcceso.registro(),
              ),
              GoRoute(
                path: 'recuperar',
                name: Ruta.recuperar.name,
                builder: (_, _) => const FormularioAcceso.recuperar(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  ref.onDispose(cambios.dispose);
  return router;
});

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/acceso/presentacion/bienvenida.dart';
import '../features/acceso/presentacion/formulario_acceso.dart';
import 'ruta.dart';

final navegacionProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    routes: [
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
  return router;
});

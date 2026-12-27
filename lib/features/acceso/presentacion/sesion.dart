import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../datos/firebase_acceso.dart';
import '../dominio/usuario.dart';

final autenticacionProvider = Provider<Autenticacion>(
  (ref) => IdentidadFirebase(FirebaseAuth.instance),
);
final perfilesProvider = Provider<Perfiles>(
  (ref) => PerfilesFirestore(FirebaseFirestore.instance),
);
final identidadProvider = StreamProvider<String?>(
  (ref) => ref.watch(autenticacionProvider).sesiones,
);
final perfilProvider = StreamProvider.autoDispose.family<Usuario?, String>(
  (ref, uid) => ref.watch(perfilesProvider).observar(uid),
);

enum Estado { carga, publico, incompleto, error, estudiante, administrador }

final sesionProvider = Provider<Estado>((ref) {
  final id = ref.watch(identidadProvider);
  if (id.hasError) return Estado.error;
  if (id.isLoading) return Estado.carga;
  final uid = id.value;
  if (uid == null) return Estado.publico;
  final perfil = ref.watch(perfilProvider(uid));
  if (perfil.hasError) return Estado.error;
  if (perfil.isLoading) return Estado.carga;
  final usuario = perfil.value;
  if (usuario == null) return Estado.incompleto;
  if (usuario.uid != uid ||
      usuario.alias.trim().isEmpty ||
      usuario.alias.length > 80) {
    return Estado.error;
  }
  return usuario.rol == Rol.administrador
      ? Estado.administrador
      : Estado.estudiante;
});

final operacionesProvider = NotifierProvider<Operaciones, bool>(
  Operaciones.new,
);

class Operaciones extends Notifier<bool> {
  @override
  bool build() => false;

  Future<Fallo?> _hacer(Future<void> Function() tarea) async {
    if (state) return Fallo.limite;
    state = true;
    try {
      await tarea();
      return null;
    } on Fallo catch (e) {
      return e;
    } on TimeoutException {
      return Fallo.red;
    } catch (_) {
      return Fallo.general;
    } finally {
      if (ref.mounted) state = false;
    }
  }

  Future<Fallo?> ingresar(String correo, String clave) => _hacer(
    () => ref.read(autenticacionProvider).ingresar(correo.trim(), clave),
  );
  Future<Fallo?> recuperar(String correo) =>
      _hacer(() => ref.read(autenticacionProvider).recuperar(correo.trim()));
  Future<Fallo?> registrar(String correo, String clave, String alias) =>
      _hacer(() async {
        final perfiles = ref.read(perfilesProvider);
        final uid = await ref
            .read(autenticacionProvider)
            .registrar(correo.trim(), clave);
        await _crear(perfiles, uid, alias);
      });

  Future<void> _crear(Perfiles perfiles, String uid, String alias) async {
    try {
      await perfiles.crear(uid, alias.trim());
    } catch (_) {
      throw Fallo.perfil;
    } finally {
      if (ref.mounted) ref.invalidate(perfilProvider(uid));
    }
  }

  Future<Fallo?> completar(String alias) => _hacer(() async {
    final uid = ref.read(identidadProvider).requireValue;
    if (uid == null || ref.read(sesionProvider) != Estado.incompleto) {
      throw Fallo.perfil;
    }
    await _crear(ref.read(perfilesProvider), uid, alias);
  });
  Future<Fallo?> salir() =>
      _hacer(() => ref.read(autenticacionProvider).salir());
  void reintentar() {
    final uid = ref.read(identidadProvider).value;
    if (uid == null) {
      ref.invalidate(identidadProvider);
    } else {
      ref.invalidate(perfilProvider(uid));
    }
  }
}

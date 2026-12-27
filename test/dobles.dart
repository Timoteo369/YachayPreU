import 'dart:async';

import 'package:yachay_preu/features/acceso/dominio/usuario.dart';

class IdentidadPrueba implements Autenticacion {
  final eventos = StreamController<String?>.broadcast();
  String? uid;
  Fallo? fallo;
  int registros = 0;
  String? destino;
  Completer<void>? espera;

  @override
  Stream<String?> get sesiones async* {
    yield uid;
    yield* eventos.stream;
  }

  void cambiar(String? valor) {
    uid = valor;
    eventos.add(valor);
  }

  @override
  Future<String> registrar(String correo, String clave) async {
    registros++;
    await espera?.future;
    if (fallo != null) throw fallo!;
    cambiar('nuevo');
    return 'nuevo';
  }

  @override
  Future<void> ingresar(String correo, String clave) async {
    if (fallo != null) throw fallo!;
    cambiar('actual');
  }

  @override
  Future<void> recuperar(String correo) async {
    destino = correo;
  }

  @override
  Future<void> salir() async => cambiar(null);
}

class PerfilesPrueba implements Perfiles {
  final usuarios = <String, Usuario>{};
  bool fallaLectura = false;
  bool fallaCreacion = false;
  @override
  Stream<Usuario?> observar(String uid) async* {
    if (fallaLectura) throw Fallo.red;
    yield usuarios[uid];
  }

  @override
  Future<void> crear(String uid, String alias) async {
    if (fallaCreacion) throw Fallo.perfil;
    usuarios.putIfAbsent(uid, () => Usuario(uid, alias, Rol.estudiante));
  }
}

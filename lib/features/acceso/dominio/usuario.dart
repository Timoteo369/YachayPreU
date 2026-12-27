enum Rol { estudiante, administrador }

class Usuario {
  const Usuario(this.uid, this.alias, this.rol);
  final String uid, alias;
  final Rol rol;
}

enum Fallo { red, credenciales, registro, limite, clave, perfil, general }

abstract interface class Autenticacion {
  Stream<String?> get sesiones;
  Future<String> registrar(String correo, String clave);
  Future<void> ingresar(String correo, String clave);
  Future<void> recuperar(String correo);
  Future<void> salir();
}

abstract interface class Perfiles {
  Stream<Usuario?> observar(String uid);
  Future<void> crear(String uid, String alias);
}

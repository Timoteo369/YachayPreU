import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../dominio/usuario.dart';

class IdentidadFirebase implements Autenticacion {
  IdentidadFirebase(this.auth);
  final FirebaseAuth auth;
  @override
  Stream<String?> get sesiones =>
      auth.authStateChanges().map((u) => u?.uid).distinct();

  Future<T> _ejecutar<T>(Future<T> Function() operacion) async {
    try {
      return await operacion();
    } on FirebaseAuthException catch (e) {
      throw switch (e.code) {
        'network-request-failed' => Fallo.red,
        'too-many-requests' => Fallo.limite,
        'weak-password' => Fallo.clave,
        'email-already-in-use' => Fallo.registro,
        'invalid-email' ||
        'invalid-credential' ||
        'invalid-login-credentials' ||
        'user-not-found' ||
        'user-disabled' ||
        'wrong-password' => Fallo.credenciales,
        _ => Fallo.general,
      };
    }
  }

  @override
  Future<String> registrar(String correo, String clave) => _ejecutar(() async {
    final cuenta = await auth.createUserWithEmailAndPassword(
      email: correo,
      password: clave,
    );
    return cuenta.user!.uid;
  });
  @override
  Future<void> ingresar(String correo, String clave) => _ejecutar(() async {
    await auth.signInWithEmailAndPassword(email: correo, password: clave);
  });
  @override
  Future<void> recuperar(String correo) async {
    try {
      await _ejecutar(() => auth.sendPasswordResetEmail(email: correo));
    } on Fallo catch (f) {
      if (f != Fallo.credenciales) rethrow;
    }
  }

  @override
  Future<void> salir() => _ejecutar(auth.signOut);
}

class PerfilesFirestore implements Perfiles {
  PerfilesFirestore(this.db);
  final FirebaseFirestore db;
  DocumentReference<Map<String, dynamic>> _doc(String uid) =>
      db.collection('users').doc(uid);

  Usuario? _leer(String uid, Map<String, dynamic>? datos) {
    if (datos == null) return null;
    final alias = datos['alias'];
    if (datos['uid'] != uid ||
        alias is! String ||
        alias.trim().isEmpty ||
        alias.length > 80 ||
        datos['createdAt'] is! Timestamp) {
      throw Fallo.perfil;
    }
    final rol = switch (datos['role']) {
      'estudiante' => Rol.estudiante,
      'administrador' => Rol.administrador,
      _ => throw Fallo.perfil,
    };
    return Usuario(uid, alias, rol);
  }

  @override
  Stream<Usuario?> observar(String uid) async* {
    final doc = _doc(uid);
    // La restauración exige confirmación remota antes de mostrar datos privados.
    final inicial = await doc
        .get(const GetOptions(source: Source.server))
        .timeout(const Duration(seconds: 15));
    if (!inicial.metadata.hasPendingWrites && !inicial.metadata.isFromCache) {
      yield _leer(uid, inicial.data());
    }
    await for (final snap in doc.snapshots(includeMetadataChanges: true)) {
      if (snap.metadata.hasPendingWrites || snap.metadata.isFromCache) continue;
      yield _leer(uid, snap.data());
    }
  }

  @override
  Future<void> crear(String uid, String alias) async {
    final doc = _doc(uid);
    // Un reintento no debe sustituir un perfil ya creado por otro proceso.
    await db.runTransaction((tx) async {
      final actual = await tx.get(doc);
      if (actual.exists) {
        _leer(uid, actual.data());
        return;
      }
      tx.set(doc, {
        'uid': uid,
        'alias': alias.trim(),
        'role': 'estudiante',
        'createdAt': FieldValue.serverTimestamp(),
      });
    });
  }
}

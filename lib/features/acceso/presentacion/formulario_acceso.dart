import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/ruta.dart';
import '../../../app/tema.dart';
import '../../../l10n/generado/textos.dart';
import '../dominio/validacion.dart';
import 'campo.dart';

enum _Modo { login, registro, recuperar }

class FormularioAcceso extends StatefulWidget {
  const FormularioAcceso.login({super.key}) : _modo = _Modo.login;
  const FormularioAcceso.registro({super.key}) : _modo = _Modo.registro;
  const FormularioAcceso.recuperar({super.key}) : _modo = _Modo.recuperar;
  final _Modo _modo;

  @override
  State<FormularioAcceso> createState() => _FormularioAccesoState();
}

class _FormularioAccesoState extends State<FormularioAcceso> {
  final _formulario = GlobalKey<FormState>();
  final _clave = TextEditingController();
  final _resultado = GlobalKey();
  bool _revisado = false;
  bool _pendiente = false;

  @override
  void dispose() {
    _clave.dispose();
    super.dispose();
  }

  void _validar() {
    FocusScope.of(context).unfocus();
    final errores = _formulario.currentState!.validateGranularly();
    setState(() {
      _revisado = true;
      _pendiente = errores.isEmpty;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final destino = errores.isEmpty
          ? _resultado.currentContext
          : errores.first.context;
      if (destino != null && destino.mounted) {
        Scrollable.ensureVisible(
          destino,
          alignment: 0.35,
          duration: const Duration(milliseconds: 180),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.fromLTRB(5, 30, 5, 28),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 474),
                child: Form(
                  key: _formulario,
                  autovalidateMode: _revisado
                      ? AutovalidateMode.onUserInteraction
                      : AutovalidateMode.disabled,
                  onChanged: () {
                    if (_pendiente) setState(() => _pendiente = false);
                  },
                  child: AutofillGroup(
                    onDisposeAction: AutofillContextAction.cancel,
                    child: _contenido(context),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _contenido(BuildContext context) {
    final t = Textos.of(context);
    final (titulo, subtitulo, accion, mensaje) = switch (widget._modo) {
      _Modo.login => (
        t.tituloLogin,
        t.subtituloLogin,
        t.entrar,
        t.loginPendiente,
      ),
      _Modo.registro => (
        t.crear,
        t.subtituloRegistro,
        t.registrar,
        t.registroPendiente,
      ),
      _Modo.recuperar => (
        t.recuperar,
        t.subtituloRecuperar,
        t.enviar,
        t.recuperacionPendiente,
      ),
    };
    final registro = widget._modo == _Modo.registro;
    final login = widget._modo == _Modo.login;
    final recuperar = widget._modo == _Modo.recuperar;
    final estilos = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Encabezado(titulo, subtitulo),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 17),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: login ? 57 : 34),
              if (recuperar) ...[
                Text(t.instrucciones),
                const SizedBox(height: 28),
              ],
              if (registro) ...[
                const Campo(TipoCampo.alias),
                const SizedBox(height: 14),
              ],
              Campo(TipoCampo.correo, ultimo: recuperar, alEnviar: _validar),
              if (login) ...[
                const SizedBox(height: 14),
                Campo(TipoCampo.claveLogin, ultimo: true, alEnviar: _validar),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => context.goNamed(Ruta.recuperar.name),
                    child: Text(t.olvido),
                  ),
                ),
              ],
              if (registro) ...[
                const SizedBox(height: 14),
                Campo(TipoCampo.claveNueva, controlador: _clave),
                const SizedBox(height: 14),
                Campo(TipoCampo.confirmacion, controlador: _clave),
                const _Consentimiento(),
              ],
              SizedBox(height: recuperar ? 40 : 30),
              FilledButton(onPressed: _validar, child: Text(accion)),
              if (!_pendiente)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    t.soloLocal,
                    textAlign: TextAlign.center,
                    style: estilos.bodySmall,
                  ),
                ),
              if (_pendiente) ...[
                const SizedBox(height: 14),
                Semantics(
                  key: _resultado,
                  liveRegion: true,
                  child: Text(mensaje, style: estilos.titleMedium),
                ),
              ],
              if (login) ...[
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Expanded(child: Divider(indent: 36)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(t.alternativa),
                    ),
                    const Expanded(child: Divider(endIndent: 36)),
                  ],
                ),
                const SizedBox(height: 24),
                _Consejo(t.ritmo, t.avance),
                const SizedBox(height: 16),
                Text(t.sinCuenta, textAlign: TextAlign.center),
                const SizedBox(height: 16),
                OutlinedButton(
                  onPressed: () => context.goNamed(Ruta.registro.name),
                  child: Text(t.crear),
                ),
              ],
              if (registro) ...[
                const SizedBox(height: 30),
                Text(
                  t.conCuenta,
                  textAlign: TextAlign.center,
                  style: estilos.bodySmall,
                ),
                TextButton(
                  onPressed: () => context.pop(),
                  child: Text(t.inicia),
                ),
              ],
              if (recuperar) ...[
                const SizedBox(height: 42),
                _Consejo(t.bandeja, t.spam, color: Colores.crema),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _Encabezado extends StatelessWidget {
  const _Encabezado(this.titulo, this.subtitulo);
  final String titulo, subtitulo;
  @override
  Widget build(BuildContext context) {
    final estilos = Theme.of(context).textTheme;
    return Row(
      children: [
        const Padding(padding: EdgeInsets.only(right: 1), child: BackButton()),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: Text(titulo, style: estilos.titleLarge),
              ),
              Text(subtitulo, style: estilos.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}

class _Consejo extends StatelessWidget {
  const _Consejo(this.titulo, this.detalle, {this.color = Colores.menta});
  final String titulo, detalle;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    constraints: const BoxConstraints(minHeight: 90),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colores.borde),
      boxShadow: const [
        BoxShadow(color: Color(0x0c214c45), offset: Offset(0, 4)),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(titulo, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 6),
        Text(detalle, style: Theme.of(context).textTheme.bodySmall),
      ],
    ),
  );
}

class _Consentimiento extends StatelessWidget {
  const _Consentimiento();
  @override
  Widget build(BuildContext context) {
    final t = Textos.of(context);
    return FormField<bool>(
      initialValue: false,
      validator: (valor) => Validacion.consentimiento(valor)?.mensaje(t),
      builder: (campo) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: MergeSemantics(
                  child: InkWell(
                    onTap: () => campo.didChange(!campo.value!),
                    child: Row(
                      children: [
                        Checkbox(
                          value: campo.value,
                          onChanged: campo.didChange,
                        ),
                        Expanded(
                          child: Text(
                            t.aceptacion,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              IconButton(
                tooltip: t.aviso,
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text(t.aviso),
                    content: SingleChildScrollView(
                      child: Text(t.avisoPendiente),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(t.cerrar),
                      ),
                    ],
                  ),
                ),
                icon: const Icon(Icons.info_outline, size: 20),
              ),
            ],
          ),
          if (campo.hasError)
            Semantics(
              liveRegion: true,
              child: Text(
                campo.errorText!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/generado/textos.dart';
import '../dominio/validacion.dart';

extension MensajeError on ErrorAcceso {
  String mensaje(Textos t) => switch (this) {
    ErrorAcceso.obligatorio => t.obligatorio,
    ErrorAcceso.correoInvalido => t.correoInvalido,
    ErrorAcceso.claveCorta => t.claveCorta,
    ErrorAcceso.diferentes => t.diferentes,
    ErrorAcceso.faltaAceptacion => t.faltaAceptacion,
  };
}

enum TipoCampo { alias, correo, claveLogin, claveNueva, confirmacion }

final _visibilidad = NotifierProvider.autoDispose
    .family<_Visibilidad, bool, TipoCampo>(_Visibilidad.new);

class _Visibilidad extends Notifier<bool> {
  _Visibilidad(TipoCampo tipo);
  @override
  bool build() => false;
  void alternar() => state = !state;
}

class Campo extends ConsumerWidget {
  const Campo(
    this.tipo, {
    super.key,
    this.controlador,
    this.ultimo = false,
    this.alEnviar,
  }) : assert(tipo != TipoCampo.confirmacion || controlador != null);
  final TipoCampo tipo;
  final TextEditingController? controlador;
  final bool ultimo;
  final VoidCallback? alEnviar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Textos.of(context);
    final (etiqueta, pista, relleno, validar) = switch (tipo) {
      TipoCampo.alias => (
        t.alias,
        t.ejemploAlias,
        AutofillHints.nickname,
        Validacion.requerido,
      ),
      TipoCampo.correo => (
        t.correo,
        t.ejemploCorreo,
        AutofillHints.email,
        Validacion.correo,
      ),
      TipoCampo.claveLogin => (
        t.clave,
        '••••••••••',
        AutofillHints.password,
        Validacion.requerido,
      ),
      TipoCampo.claveNueva => (
        t.clave,
        t.minimo,
        AutofillHints.newPassword,
        Validacion.nuevaClave,
      ),
      TipoCampo.confirmacion => (
        t.confirmar,
        t.repetir,
        AutofillHints.newPassword,
        (String? v) => Validacion.confirmar(v, controlador!.text),
      ),
    };
    final esClave = tipo != TipoCampo.alias && tipo != TipoCampo.correo;
    final visible = esClave && ref.watch(_visibilidad(tipo));
    final esConfirmacion = tipo == TipoCampo.confirmacion;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ExcludeSemantics(
          child: Text(etiqueta, style: Theme.of(context).textTheme.labelMedium),
        ),
        const SizedBox(height: 4),
        Semantics(
          label: etiqueta,
          child: TextFormField(
            controller: tipo == TipoCampo.confirmacion ? null : controlador,
            maxLength: tipo == TipoCampo.alias ? 80 : null,
            keyboardType: tipo == TipoCampo.correo
                ? TextInputType.emailAddress
                : esClave
                ? TextInputType.visiblePassword
                : TextInputType.name,
            autofillHints: [relleno],
            textInputAction: ultimo
                ? TextInputAction.done
                : TextInputAction.next,
            onFieldSubmitted: ultimo ? (_) => alEnviar?.call() : null,
            obscureText: esClave && !visible,
            enableSuggestions: !esClave,
            autocorrect: false,
            style: const TextStyle(fontSize: 14),
            validator: (valor) => validar(valor)?.mensaje(t),
            decoration: InputDecoration(
              hintText: pista,
              counterText: '',
              suffixIcon: esClave
                  ? IconButton(
                      tooltip: esConfirmacion
                          ? (visible
                                ? t.ocultarConfirmacion
                                : t.mostrarConfirmacion)
                          : (visible ? t.ocultar : t.mostrar),
                      onPressed: () =>
                          ref.read(_visibilidad(tipo).notifier).alternar(),
                      icon: Icon(
                        visible
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        size: 21,
                      ),
                    )
                  : null,
            ),
          ),
        ),
      ],
    );
  }
}

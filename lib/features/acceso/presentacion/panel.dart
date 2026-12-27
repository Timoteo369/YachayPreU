import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../l10n/generado/textos.dart';
import '../../../app/ruta.dart';
import '../../../app/tema.dart';
import '../dominio/usuario.dart';
import 'sesion.dart';

class Panel extends ConsumerStatefulWidget {
  const Panel({super.key});
  @override
  ConsumerState<Panel> createState() => _PanelState();
}

class _PanelState extends ConsumerState<Panel> {
  final alias = TextEditingController();
  bool fallo = false;
  @override
  void dispose() {
    alias.dispose();
    super.dispose();
  }

  Future<void> ejecutar(Future<Fallo?> tarea) async {
    final error = await tarea;
    if (mounted) setState(() => fallo = error != null);
  }

  @override
  Widget build(BuildContext context) {
    final t = Textos.of(context);
    final estado = ref.watch(sesionProvider);
    final uid = ref.watch(identidadProvider).value;
    final ocupado = ref.watch(operacionesProvider);
    final acciones = ref.read(operacionesProvider.notifier);
    final estilos = Theme.of(context).textTheme;
    final usuario = uid == null ? null : ref.watch(perfilProvider(uid)).value;
    final admin = estado == Estado.administrador;
    final perfil = GoRouterState.of(context).name == Ruta.perfil.name;
    final valido = estado == Estado.estudiante || admin;
    if ((estado == Estado.carga || estado == Estado.publico || ocupado) &&
        !valido) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (valido && usuario != null) ...[
                    Row(
                      children: [
                        if (perfil)
                          const BackButton()
                        else
                          const CircleAvatar(
                            backgroundColor: Colores.menta,
                            child: Icon(Icons.menu_book_outlined),
                          ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Semantics(
                            header: true,
                            child: Text(
                              perfil
                                  ? t.perfil
                                  : admin
                                  ? t.panel
                                  : t.saludo(usuario.alias),
                              style: estilos.titleLarge,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Card(
                      color: perfil ? Colors.white : Colores.verde,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              perfil
                                  ? usuario.alias
                                  : admin
                                  ? t.gestion
                                  : t.rutaEstudio,
                              style: estilos.titleMedium?.copyWith(
                                color: perfil ? Colores.tinta : Colors.white,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              perfil
                                  ? (admin ? t.administrador : t.estudiante)
                                  : admin
                                  ? t.catalogoPendiente
                                  : t.estudia,
                              style: estilos.titleLarge?.copyWith(
                                color: perfil ? Colores.verde : Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (!perfil)
                      OutlinedButton.icon(
                        onPressed: () => context.pushNamed(Ruta.perfil.name),
                        icon: const Icon(Icons.person_outline),
                        label: Text(t.perfil),
                      )
                    else ...[
                      Text(t.aviso, style: estilos.titleMedium),
                      Text(t.avisoPendiente),
                    ],
                  ] else if (estado == Estado.incompleto) ...[
                    Text(t.faltaPerfil, style: estilos.titleLarge),
                    Text(t.explicacionPerfil),
                    TextField(
                      enabled: !ocupado,
                      controller: alias,
                      maxLength: 80,
                      decoration: InputDecoration(labelText: t.alias),
                      onChanged: (_) => setState(() => fallo = false),
                    ),
                    FilledButton(
                      onPressed: alias.text.trim().isEmpty
                          ? null
                          : () => ejecutar(acciones.completar(alias.text)),
                      child: Text(t.completar),
                    ),
                  ] else ...[
                    Text(t.errorPerfil, style: estilos.titleMedium),
                    FilledButton(
                      onPressed: acciones.reintentar,
                      child: Text(t.reintentar),
                    ),
                  ],
                  if (fallo)
                    Semantics(liveRegion: true, child: Text(t.errorGeneral)),
                  const SizedBox(height: 24),
                  OutlinedButton.icon(
                    onPressed: ocupado
                        ? null
                        : () => ejecutar(acciones.salir()),
                    icon: const Icon(Icons.logout),
                    label: Text(t.salir),
                  ),
                  if (ocupado) const LinearProgressIndicator(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

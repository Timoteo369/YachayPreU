import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/generado/textos.dart';
import 'navegacion.dart';
import 'tema.dart';

class YachayPreU extends ConsumerWidget {
  const YachayPreU({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => Textos.of(context).nombreApp,
      theme: tema,
      routerConfig: ref.watch(navegacionProvider),
      localizationsDelegates: const [
        Textos.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      // Habilitar qu solo tras validar el catálogo y los controles de Material.
      supportedLocales: const [Locale('es')],
    );
  }
}

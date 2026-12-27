import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/aplicacion.dart';

import 'firebase_options.dart';
import 'l10n/generado/textos.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: Arranque()));
}

class Arranque extends StatefulWidget {
  const Arranque({super.key});
  @override
  State<Arranque> createState() => _ArranqueState();
}

class _ArranqueState extends State<Arranque> {
  Future<FirebaseApp> iniciar() =>
      Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  late Future<FirebaseApp> inicio = iniciar();
  @override
  Widget build(BuildContext context) => FutureBuilder(
    future: inicio,
    builder: (context, snapshot) {
      if (snapshot.hasData) return const YachayPreU();
      return MaterialApp(
        localizationsDelegates: const [
          Textos.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: const [Locale('es')],
        home: Scaffold(
          body: Center(
            child: Builder(
              builder: (context) => snapshot.hasError
                  ? FilledButton(
                      onPressed: () => setState(() => inicio = iniciar()),
                      child: Text(Textos.of(context).errorInicio),
                    )
                  : const CircularProgressIndicator(),
            ),
          ),
        ),
      );
    },
  );
}

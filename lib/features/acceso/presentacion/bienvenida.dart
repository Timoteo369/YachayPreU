import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../app/ruta.dart';
import '../../../app/tema.dart';
import '../../../l10n/generado/textos.dart';

class Bienvenida extends StatelessWidget {
  const Bienvenida({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colores.verde,
        body: Stack(
          children: [
            const Positioned(top: -10, right: -82, child: _Circulo(320)),
            const Positioned(bottom: -4, left: -86, child: _Circulo(286)),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, limites) {
                  final alto = limites.maxHeight;
                  return SingleChildScrollView(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: alto,
                          maxWidth: 480,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 25,
                            vertical: 24,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: _portada(context, alto),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _portada(BuildContext context, double alto) {
    final t = Textos.of(context);
    return [
      SizedBox(height: alto * .105),
      const Center(
        child: CustomPaint(size: Size(32, 28), painter: _Libro()),
      ),
      SizedBox(height: alto * .065),
      Semantics(
        header: true,
        child: Text(
          t.nombreApp,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 34,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      const SizedBox(height: 22),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 26),
        child: Text(
          t.lema,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
            height: 1.55,
          ),
        ),
      ),
      SizedBox(height: alto * .085),
      Container(
        constraints: const BoxConstraints(minHeight: 130),
        padding: const EdgeInsets.all(19),
        decoration: BoxDecoration(
          color: const Color(0xfff1faf6),
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(color: Color(0x557ecebf), offset: Offset(0, 4)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t.propuesta,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontSize: 16),
            ),
            const SizedBox(height: 9),
            Text(
              t.resumen,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(height: 1.6),
            ),
          ],
        ),
      ),
      SizedBox(height: alto * .065),
      FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: Colores.oro,
          foregroundColor: Colores.tinta,
        ),
        onPressed: () => context.goNamed(Ruta.login.name),
        child: Text(t.comenzar),
      ),
      const SizedBox(height: 22),
      Text(
        t.independencia,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 12,
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
    ];
  }
}

class _Circulo extends StatelessWidget {
  const _Circulo(this.diametro);
  final double diametro;
  @override
  Widget build(BuildContext context) => Container(
    width: diametro,
    height: diametro,
    decoration: const BoxDecoration(
      shape: BoxShape.circle,
      color: Color(0xff309389),
    ),
  );
}

class _Libro extends CustomPainter {
  const _Libro();
  @override
  void paint(Canvas canvas, Size size) {
    final trazo = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeJoin = StrokeJoin.round
      ..color = Colors.white;
    canvas.drawPath(
      Path()
        ..moveTo(2, 4)
        ..quadraticBezierTo(9, 1, 16, 7)
        ..quadraticBezierTo(23, 1, 30, 4)
        ..lineTo(30, 23)
        ..quadraticBezierTo(23, 20, 16, 25)
        ..quadraticBezierTo(9, 20, 2, 23)
        ..close()
        ..moveTo(16, 7)
        ..lineTo(16, 25),
      trazo,
    );
    canvas.drawPath(
      Path()
        ..moveTo(21, 3)
        ..lineTo(21, 14)
        ..lineTo(24, 11)
        ..lineTo(26, 14)
        ..lineTo(26, 3)
        ..close(),
      trazo
        ..color = Colores.oro
        ..strokeWidth = 1.5,
    );
  }

  @override
  bool shouldRepaint(_Libro oldDelegate) => false;
}

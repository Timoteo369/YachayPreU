# Bitácora de YachayPreU

Agregar entradas en orden cronológico. Indicar la fuente de cada resultado y dejar un siguiente paso reproducible.

## Base Flutter para Android · 16befe6

**Inspección del repositorio.** El historial identifica `16befe6` como inicialización Flutter. El paquete `yachay_preu` declara Dart `^3.14.0`. Se observan el contador de ejemplo en `lib/main.dart` y una prueba que comprueba el incremento de cero a uno en `test/widget_test.dart`. El identificador Android es `pe.edu.unsaac.yachay_preu`. La variante release usa actualmente la firma debug.

**Validación inicial reportada por el equipo.** Arch Linux, aproximadamente 8 GB de RAM, Flutter 3.50.1 y Dart 3.14.0. Análisis estático sin observaciones y una prueba automatizada aprobada. APK debug compilado, instalado y abierto en el emulador Pixel_4 con Android API 35.

**Incidencia y solución reportadas.** El emulador se interrumpió por falta de memoria (OOM). Se redujeron los recursos asignados al emulador y se instaló el APK mediante ADB. El equipo confirmó el lanzamiento. Quedan por documentar los valores exactos de memoria y CPU utilizados.

## 2026-12-27 · Documentación base

- Rama inspeccionada: `feature/documentacion-base`. Referencia inicial: `16befe6`.
- Se revisaron historial, manifiesto de dependencias, aplicación de ejemplo, prueba y configuración Gradle. Se prepararon AGENTS.md, PLAN_TRABAJO.md, BITACORA.md y README.md.
- Verificación documental. Los resultados de ejecución anteriores proceden del equipo. En esta revisión no se ejecutaron análisis Flutter, pruebas ni compilaciones.
- Pendientes: revisión humana, incorporación de los 21 PNG y validación en Android físico. Las historias del MVP y las evidencias académicas siguen pendientes.
- Continuación: contrastar los diseños con HU01 y HU08, acordar rutas y permisos para E3 y registrar el dispositivo físico disponible.

## Revisión académica y visual · feature/documentacion-base

- Se revisaron las ocho páginas de la Consigna académica oficial. Se contrastaron E3, E4 y E5 con §6, los mínimos con §8 y las evidencias con los anexos B y C. Se incorporó el indicador 4.3.1 de la meta 4.3 del ODS 4. Falta sustentar el contexto y contrastar resultados con datos citados.
- Se inspeccionaron visualmente los 24 PNG y se compararon sus nombres y dimensiones con el índice JSON y su README. Coinciden las 24 entradas con los archivos. Hay 18 originales conservados, tres actualizaciones (bienvenida, perfil y tutor) y tres diseños nuevos (Premium, consumo IA y suscripción). Esta revisión resuelve el pendiente anterior sobre disponibilidad de PNG.
- Se ampliaron los criterios propuestos de HU07 y HU08 con advertencia y reporte de respuestas y con publicación y despublicación administrativa. Los pagos reales quedan para después del MVP.
- Falta recuperar E2 y cotejar los 18 RF, 15 RNF y ocho historias, sus criterios, prototipo navegable, diagramas C4, modelo de datos y backlog. El PDF disponible contiene la consigna general.
- Pendientes de acreditación: validación con usuarios y consentimientos, ejecución física, pruebas, backend, firma release, entregables, historial por integrante y sustentación. Registrar el apoyo de IA en esta revisión documental para el Anexo C y recabar firmas. No se ejecutaron pruebas Flutter ni compilaciones en esta revisión.
- Siguiente paso: cotejar la versión entregada de E2 con la tabla del plan y enlazar evidencias disponibles por historia antes de cerrar criterios.

## Revisión parcial de trazabilidad · feature/documentacion-base

- En `docs/academico/` solo se encontró la consigna PDF. El historial local consultado con `git log --all --oneline -- '*.docx'` no devolvió versiones de Word. La revisión íntegra de la propuesta sigue bloqueada por falta del archivo.
- Se contrastaron los mínimos de la consigna con el plan, AGENTS.md y la guía e índice de diseño. Se comprobó la presencia de los 24 nombres del índice en el plan. Se documentaron las decisiones de E3, los límites de la evidencia visual y la separación entre entrega académica y evolución comercial.
- Pendiente recibir el DOCX, recuperar identificadores y criterios originales de los 18 RF, 15 RNF y ocho historias y contrastarlos individualmente con las propuestas. No se acreditó cumplimiento funcional.

## Cotejo de la propuesta E2 recuperada · feature/documentacion-base

- Se revisó la propuesta técnica E2, incluidos sus anexos. Se compararon las secciones 6.3–6.10 y 6.26–6.27 con la consigna, el plan y AGENTS.md. Se sustituyeron las historias provisionales por ocho fichas con 43 criterios y se trasladaron las comprobaciones de 18 RF y las evidencias previstas de 15 RNF al [plan](PLAN_TRABAJO.md#matriz-de-trazabilidad).
- Se corrigió la interpretación anterior de HU-07 y HU-08. E2 ya contempla aviso y reporte del tutor y publicación y despublicación del catálogo. Se registraron la omisión de RF-16 en la matriz, la ambigüedad de RF-10, las prioridades del backlog y la doble asociación de CP-F15.
- Se relacionaron las 21 referencias del Anexo C con los diseños actuales. Premium, consumo IA y suscripción completan los 24 PNG. Las cuotas técnicas pertenecen al MVP. Las compras y la publicación en Google Play quedan para una fase posterior.
- Pendientes de revisión humana y validación con usuarios. Confirmar las diferencias documentadas y completar los enlaces de Figma. Para E3 preparar pruebas de HU-01 y HU-08 sobre cursos y temas con ambos roles en Android físico. Conservar resultados con la ficha de la tabla 38 de E2.
- Esta revisión documental no acredita implementación ni ejecución de los casos de E2. Registrar el apoyo de IA en el cotejo y la transcripción para la declaración académica.

## Resolución aprobada de discrepancias de E2 · feature/documentacion-base

El equipo resolvió los cuatro puntos abiertos en el cotejo anterior. El [plan](PLAN_TRABAJO.md#decisiones-aprobadas-sobre-e2) conserva los textos originales y distingue las decisiones de aceptación.

- **RF-10** (tabla 7). Prevalece la secuencia de HU-06/CA-01 y CA-02. Mostrar la pregunta y ocultar la respuesta hasta que el estudiante pida revelarla. Verificar con UT-08 y CP-F09.
- **RF-16** (§§6.9–6.10). Se incorporó a las ocho filas de la matriz. Comprobar español y quechua en cada historia con RNF-09 y BT-04.
- **CP-F15** (tablas 30 y 36). Se mantienen HU-03 y HU-08 para comprobar la licencia, el bloqueo de publicación y el acceso del estudiante a recursos autorizados.
- **HU-05, HU-06 y HU-07** (tablas 11 y 13). Se conservan las historias P0 y las tareas PB-09 a PB-12 P1. Las dependencias determinan el orden de implementación. Las ocho historias siguen en el MVP.
- **Acceso a fuentes.** Ambos originales estaban sin seguimiento. Se añadieron dos exclusiones exactas a `.gitignore` mientras se confirman permisos de redistribución. Se documentó [cómo solicitar copias privadas](PLAN_TRABAJO.md#acceso-a-los-originales-académicos). Las pruebas funcionales y la validación con usuarios siguen pendientes.

## Plantilla para copiar

- Fecha, integrante y rama:
- Historia o tarea, objetivo y criterios de aceptación:
- Cambios y archivos afectados:
- Entorno, comandos, resultados y fuente de verificación:
- Evidencias, commit o pull request disponibles:
- Incidencia, solución y comprobación posterior:
- Decisiones, pendientes y bloqueos:
- Siguiente paso y forma de reproducirlo:

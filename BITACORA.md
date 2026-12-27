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

## 2026-12-27 · Arquitectura base y acceso local · feature/arquitectura-base

- Base comprobada con Git en `5184bec`. Se leyeron las directrices, el plan, la entrada anterior y las referencias de bienvenida, login, registro y recuperación. Se sustituyó el contador por YachayPreU y se actualizó la etiqueta de Android.
- HU-01 parcial. Rutas nombradas `/`, `/login`, `/login/registro` y `/login/recuperar`. Se verificaron retornos y conservación del correo. Los envíos válidos explican el bloqueo por Firebase. No hay sesión, persistencia de credenciales, correos, backend ni consentimiento legal registrado.
- Se usaron Riverpod para el router y la visibilidad de claves, go_router para navegación anidada y flutter_localizations e intl para catálogos ARB. Las reglas de validación son Dart puro. La capa de datos contiene los recursos lingüísticos locales. El repositorio de identidad queda para la fase Firebase.
- Se aproximó la tipografía de los PNG con Roboto y pesos 400–700. El libro se dibujó en Flutter. Se añadieron controles para mostrar claves y consultar el estado del aviso de privacidad. Se revisaron cuatro renderizados temporales de widgets a 390 × 844. Se corrigió la tipografía de los botones. Se usaron los delegados de material_ui para traducir controles nativos al español. El catálogo quechua necesita traducción y revisión.
- Entorno verificado con Flutter 3.50.1 y Dart 3.14.0. `flutter pub get` resolvió las dependencias, `dart format` procesó 11 archivos Dart de autoría propia y `flutter analyze` finalizó sin observaciones. `flutter test` aprobó 12 pruebas (3 unitarias y 9 de widgets). Se corrigió la liberación del recurso de semántica en la prueba de accesibilidad. Se comprobó navegación, errores, controles de 48 dp, visibilidad, respaldo de idioma y tamaño reducido con teclado simulado y texto al 200 %.
- Control de cambios. `git diff --check` terminó con código 0. Se revisaron también los 12 archivos nuevos mediante `git diff --no-index --check` sin avisos de espacios.
- Sin ejecución de Gradle, emulador ni teléfono físico en esta fase. Faltan TalkBack, revisión visual en Android, traducción validada, términos y privacidad definitivos, Firebase y pruebas de integración. Registrar en el Anexo C el apoyo de IA en código, pruebas y documentación.
- Siguiente paso tras revisión humana. Ejecutar `flutter pub get`, `flutter analyze`, `flutter test` y validar los recorridos en un Android físico con datos sintéticos. Preparar Firebase de desarrollo para HU-01 y la protección de rutas por rol.

## Contraste de la barra de estado · feature/arquitectura-base

- **Verificación previa reportada por el equipo.** El APK debug se compiló correctamente en 29 segundos. La instalación y ejecución en el emulador Pixel_4 con Android API 35 fueron satisfactorias. El equipo revisó visualmente bienvenida, inicio de sesión, registro y recuperación, comprobó la navegación y confirmó los mensajes de autenticación pendiente.
- **HU-01 · RNF-08.** Bienvenida conserva los iconos claros sobre verde. En `formulario_acceso.dart` se definieron iconos oscuros sobre fondo claro para inicio de sesión, registro y recuperación.
- **Comprobación local posterior.** Se formateó el Dart modificado. `flutter analyze` terminó sin observaciones y `flutter test` aprobó las 12 pruebas.
- **Siguiente comprobación.** Volver a abrir las cuatro vistas en Pixel_4 y comprobar el contraste de la barra al avanzar y regresar. Siguen pendientes HU-01, Firebase Authentication, las pruebas en Android físico y la traducción y validación del quechua.

## 2026-12-27 · HU-01 · feature/firebase-auth · Integración de desarrollo

- Se revisaron el plan, la consigna, E2, los diseños de acceso, inicio, perfil y administración y los cambios locales de FlutterFire. Se mantuvo la configuración Android existente y se excluyeron de Git los dos archivos locales de cliente. Se conservan las exclusiones de originales académicos.
- Se conectaron los formularios a Firebase Auth. La sesión observada por Riverpod exige un perfil confirmado en `users/{uid}`. La recuperación de registro parcial usa una transacción de creación exclusiva de estudiante. Se añadieron las rutas de espera, inicio, perfil y administración, la salida y el aviso provisional. Ver [configuración y reproducción](README.md#configuración-de-desarrollo-para-hu-01).
- Verificación propia. Se formatearon 11 archivos Dart. Se corrigieron cinco observaciones de llaves y el análisis final terminó limpio. Se ajustó el selector de la prueba del perfil incompleto. La ejecución secuencial de `flutter test --no-pub --concurrency=1 -r expanded` aprobó 23 pruebas con repositorios de prueba y validadores locales.
- El Firebase CLI rechazó Java 17. Se usó el JBR 25 de Android Studio solo para el proceso del emulador Firestore local con `demo-yachaypreu`. Pasaron cinco pruebas de reglas y se apagó el emulador. No se inició Android ni Gradle. No se desplegaron reglas ni se verificaron cuentas reales.
- HU-01/CA-01–06 siguen pendientes de aceptación. Tras revisión humana, comprobar configuración, permisos efectivos, recuperación de correo, persistencia y salida en Android con cuentas de desarrollo. Faltan textos legales definitivos, quechua validado, TalkBack, teléfono físico y prueba de integración. Documentar el apoyo de IA para el Anexo C.

## Plantilla para copiar

- Fecha, integrante y rama:
- Historia o tarea, objetivo y criterios de aceptación:
- Cambios y archivos afectados:
- Entorno, comandos, resultados y fuente de verificación:
- Evidencias, commit o pull request disponibles:
- Incidencia, solución y comprobación posterior:
- Decisiones, pendientes y bloqueos:
- Siguiente paso y forma de reproducirlo:

# YachayPreU

Aplicación Android de preparación preuniversitaria dirigida inicialmente a postulantes a la Universidad Nacional de San Antonio Abad del Cusco (UNSAAC). El proyecto busca contribuir al **ODS 4, meta 4.3**, facilitando el acceso equitativo a la educación superior mediante recursos gratuitos, estudio sin conexión y una interfaz en español y quechua.

Trabajo Integrador de Desarrollo de Software II · 2026-II. La [consigna académica oficial](PLAN_TRABAJO.md#acceso-a-los-originales-académicos) establece los requisitos de evaluación. El **indicador 4.3.1** mide la participación de jóvenes y adultos en educación y formación formal y no formal durante los últimos 12 meses, por sexo. Queda pendiente contrastar los resultados del proyecto con este indicador.

## Estado actual

La primera fase de **HU-01** ofrece cuatro vistas Flutter con navegación y validación local. Usa datos de prueba. Al enviar un formulario válido, la interfaz informa que falta Firebase Authentication. No se crean cuentas ni sesiones, no se envían correos y no se guarda el consentimiento. Los textos legales definitivos y la autorización por roles siguen pendientes.

| Nombre de ruta | Ruta | Comportamiento disponible |
| --- | --- | --- |
| `bienvenida` | `/` | Comenzar abre el acceso. |
| `login` | `/login` | Valida correo y contraseña. Permite mostrar la clave, abrir registro o recuperar el acceso. |
| `registro` | `/login/registro` | Comprueba alias, correo, clave de ocho caracteres como mínimo, confirmación y aceptación local. |
| `recuperar` | `/login/recuperar` | Valida el formato del correo sin consultar la existencia de una cuenta. |

Volver desde registro o recuperación conserva las entradas del formulario de inicio de sesión. El botón Atrás desde inicio de sesión regresa a la bienvenida.

El identificador Android provisional es `pe.edu.unsaac.yachay_preu`. La configuración release todavía utiliza la firma de depuración.

El equipo reportó un análisis inicial sin observaciones, una prueba aprobada y el lanzamiento del APK debug en Pixel_4, emulador Android API 35. La ejecución en un teléfono físico queda pendiente. El alcance declarado de E2 comprende 18 requisitos funcionales, 15 no funcionales y ocho historias. El [plan de trabajo](PLAN_TRABAJO.md#matriz-de-trazabilidad) recoge los 43 criterios de aceptación de la [propuesta E2](PLAN_TRABAJO.md#acceso-a-los-originales-académicos) y sus pruebas previstas. El lanzamiento informado corresponde a la plantilla anterior. Falta validar esta versión en Android.

## Diseño disponible

El [índice](docs/diseno/mockups/indice.json) y la [guía de mockups](docs/diseno/mockups/README.md) documentan 24 PNG. Se conservaron 18, se actualizaron bienvenida, perfil y tutor IA y se añadieron [Premium](docs/diseno/mockups/premium.png), [consumo IA](docs/diseno/mockups/consumo_ia.png) y [suscripción](docs/diseno/mockups/suscripcion.png). El plan agrupa las referencias por flujo. Las primeras cuatro vistas usan componentes Flutter y dibujo nativo. Las imágenes de referencia permanecen fuera de los recursos empaquetados. Quedan pendientes las capturas de la aplicación ejecutándose, los créditos de autoría y las atribuciones de terceros con sus licencias.

## Alcance previsto del MVP

El estudiante podrá gestionar su sesión, buscar cursos y temas, consultar materiales y videos autorizados, guardar favoritos, crear y editar flashcards, practicar recuerdo activo, revisar su progreso y consultar por texto a un tutor de IA. El tutor advertirá sobre posibles errores y permitirá reportar respuestas. El administrador gestionará cursos, temas y recursos y podrá publicar y despublicar contenidos.

El diseño contempla accesibilidad, manejo de errores, almacenamiento local y sincronización tras recuperar la conexión. Las consultas al tutor requerirán conexión.

## Arquitectura e idiomas

- `lib/main.dart` inicia el ámbito de Riverpod. `lib/app/` contiene la configuración Material 3, el tema, los nombres de ruta y el router de go_router.
- `lib/features/acceso/presentacion/` contiene bienvenida, el formulario compartido y sus campos. Riverpod gestiona el ciclo de vida del router y la visibilidad independiente de las contraseñas. Los controladores de texto permanecen en los formularios.
- `lib/features/acceso/dominio/` valida entradas con Dart puro. `datos/l10n/` contiene los catálogos ARB de acceso. El repositorio remoto de identidad queda pendiente hasta integrar Firebase.

El único idioma habilitado es español. Los dispositivos en quechua (`qu`) u otros idiomas reciben español, incluidos los controles Material. Para actualizar los textos, edita `app_es.arb` y ejecuta `flutter gen-l10n`. Consulta `lib/l10n/generado/traducciones_pendientes.json` y completa `app_qu.arb` con traducciones validadas por hablantes. Antes de habilitar `qu` en `lib/app/aplicacion.dart`, verifica el soporte de los delegados del SDK y proporciona respaldo en español para los controles sin traducción. Flutter genera los archivos locales mediante `l10n.yaml` durante `flutter pub get`.

### Servicios previstos

Firebase Authentication gestionará la identidad. Cloud Firestore y Firebase Storage alojarán registros y archivos. SQLite y archivos locales permitirán estudiar sin conexión. La sincronización utilizará identificadores únicos, control de conflictos y prevención de duplicados.

Cloud Functions mediará las consultas de IA y controlará permisos, consumo y cuotas desde el servidor.

## Instalación y ejecución

El entorno inicial reportado usa Arch Linux, Flutter 3.50.1 y Dart 3.14.0. El proyecto declara Dart `^3.14.0`. Prepara Git, Flutter con Dart, Android SDK con ADB, un JDK compatible con Java 17 y un emulador o teléfono con depuración USB autorizada.

Para reproducir esta fase durante la revisión, usa la copia local en `feature/arquitectura-base` desde `flutter pub get`. Para una copia nueva de la rama de integración, ejecuta lo siguiente y corrige las incidencias de Android que indique Flutter.

```bash
git clone --branch develop https://github.com/Timoteo369/YachayPreU.git
cd YachayPreU
flutter doctor -v
flutter pub get
flutter devices
flutter run -d <id_dispositivo>
```

Sustituye `<id_dispositivo>` por el identificador listado. En equipos con unos 8 GB de RAM, si el emulador se interrumpe por falta de memoria, reduce su memoria y CPU y arráncalo de nuevo. Con un único dispositivo conectado, puedes instalar el APK por separado y abrir la aplicación desde Android.

```bash
flutter build apk --debug
adb devices
adb install -r build/app/outputs/flutter-apk/app-debug.apk
```

## Análisis y pruebas

Desde la raíz del proyecto, ejecuta estos comandos para revisar el código y correr las pruebas disponibles.

```bash
flutter analyze
flutter test
```

La suite de acceso incluye 3 pruebas unitarias y 9 de widgets. Cubre validación, navegación y retorno, mensajes de backend pendiente, visibilidad de claves, respaldo al español, etiquetas y controles táctiles, teclado simulado y texto al 200 % en 320 × 480. Para E4 se requieren al menos diez pruebas unitarias o de widget y una de integración.

## Hoja de ruta

- **E3.** Avance funcional del 50 % con autenticación, navegación, diseño de interfaz, CRUD de cursos y temas y validación en Android físico.
- **E4.** Ocho historias, dos roles, backend desplegado, estudio offline, sincronización, dos idiomas, accesibilidad, pruebas, documentación y APK release firmado.
- **E5.** Demostración en vivo de diez minutos y defensa individual de cinco minutos por integrante.
- **Después del MVP.** Reservar los pagos reales para esta fase. Preparar la publicación en Google Play y evaluar los planes Free y Premium y paquetes de créditos de IA.

Consulta el [plan de trabajo](PLAN_TRABAJO.md) para revisar criterios y entregables, la [bitácora](BITACORA.md) para retomar el último avance y la [guía de desarrollo](AGENTS.md) para colaborar desde ramas `feature/*` hacia `develop`. La rama estable es `main`.

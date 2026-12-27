# YachayPreU

Aplicación Android de preparación preuniversitaria dirigida inicialmente a postulantes a la Universidad Nacional de San Antonio Abad del Cusco (UNSAAC). El proyecto busca contribuir al **ODS 4, meta 4.3**, facilitando el acceso equitativo a la educación superior mediante recursos gratuitos, estudio sin conexión y una interfaz en español y quechua.

Trabajo Integrador de Desarrollo de Software II · 2026-II. La [consigna académica oficial](PLAN_TRABAJO.md#acceso-a-los-originales-académicos) establece los requisitos de evaluación. El **indicador 4.3.1** mide la participación de jóvenes y adultos en educación y formación formal y no formal durante los últimos 12 meses, por sexo. Queda pendiente contrastar los resultados del proyecto con este indicador.

## Estado actual

**HU-01 en verificación · solo desarrollo.** Se integraron Firebase Authentication y Cloud Firestore en Android. Los formularios envían operaciones reales a `yachaypreu-dev` cuando se usa la configuración local. Usa exclusivamente cuentas y alias sintéticos de desarrollo. El registro público sigue pendiente de aprobación legal, revisión de permisos y pruebas en Android. La casilla confirma el uso de datos de prueba y no registra consentimiento legal.

| Nombre de ruta | Ruta | Comportamiento disponible |
| --- | --- | --- |
| `bienvenida` | `/` | Comenzar abre el acceso. |
| `login` | `/login` | Autentica por correo y contraseña. El perfil confirmado determina el destino. |
| `registro` | `/login/registro` | Crea una cuenta y solicita un perfil de estudiante tras validar los campos y la casilla de desarrollo. |
| `recuperar` | `/login/recuperar` | Solicita el restablecimiento con un mensaje neutro para cuentas existentes o desconocidas. |
| `espera` | `/espera` | Restaura identidad y verifica el perfil. Permite reintentar, completar un perfil ausente o salir. |
| `inicio` | `/inicio` | Bienvenida privada del estudiante con acceso al perfil y salida. |
| `admin` | `/admin` | Entrada exclusiva de administrador. El CRUD sigue pendiente. |
| `perfil` | `/perfil` | Ambos roles pueden ver su alias, rol, aviso provisional y cerrar sesión. |

Volver desde registro o recuperación conserva las entradas del formulario de inicio de sesión. El botón Atrás desde inicio de sesión regresa a la bienvenida.

El identificador Android provisional es `pe.edu.unsaac.yachay_preu`. La configuración release todavía utiliza la firma de depuración.

El equipo reportó un análisis inicial sin observaciones, una prueba aprobada y el lanzamiento del APK debug en Pixel_4, emulador Android API 35. La ejecución en un teléfono físico queda pendiente. El alcance declarado de E2 comprende 18 requisitos funcionales, 15 no funcionales y ocho historias. El [plan de trabajo](PLAN_TRABAJO.md#matriz-de-trazabilidad) recoge los 43 criterios de aceptación de la [propuesta E2](PLAN_TRABAJO.md#acceso-a-los-originales-académicos) y sus pruebas previstas. El equipo también comprobó las cuatro pantallas de acceso en el emulador antes de integrar Firebase. Falta validar esta versión en Android.

## Diseño disponible

El [índice](docs/diseno/mockups/indice.json) y la [guía de mockups](docs/diseno/mockups/README.md) documentan 24 PNG. Se conservaron 18, se actualizaron bienvenida, perfil y tutor IA y se añadieron [Premium](docs/diseno/mockups/premium.png), [consumo IA](docs/diseno/mockups/consumo_ia.png) y [suscripción](docs/diseno/mockups/suscripcion.png). El plan agrupa las referencias por flujo. Las primeras cuatro vistas usan componentes Flutter y dibujo nativo. Las imágenes de referencia permanecen fuera de los recursos empaquetados. Quedan pendientes las capturas de la aplicación ejecutándose, los créditos de autoría y las atribuciones de terceros con sus licencias.

## Alcance previsto del MVP

El estudiante podrá gestionar su sesión, buscar cursos y temas, consultar materiales y videos autorizados, guardar favoritos, crear y editar flashcards, practicar recuerdo activo, revisar su progreso y consultar por texto a un tutor de IA. El tutor advertirá sobre posibles errores y permitirá reportar respuestas. El administrador gestionará cursos, temas y recursos y podrá publicar y despublicar contenidos.

El diseño contempla accesibilidad, manejo de errores, almacenamiento local y sincronización tras recuperar la conexión. Las consultas al tutor requerirán conexión.

## Arquitectura e idiomas

- `lib/main.dart` inicia el ámbito de Riverpod. `lib/app/` contiene la configuración Material 3, el tema, los nombres de ruta y el router de go_router.
- `lib/features/acceso/presentacion/` contiene bienvenida, el formulario compartido y sus campos. Riverpod gestiona el ciclo de vida del router y la visibilidad independiente de las contraseñas. Los controladores de texto permanecen en los formularios.
- `lib/features/acceso/dominio/` valida entradas con Dart puro. `datos/l10n/` contiene los catálogos ARB de acceso. Los contratos y la entidad están en dominio. `datos/firebase_acceso.dart` implementa identidad y perfiles. `presentacion/sesion.dart` inyecta repositorios, coordina operaciones y observa cambios mediante Riverpod. Las pruebas sustituyen estos repositorios dentro de ProviderScope.

El único idioma habilitado es español. Los dispositivos en quechua (`qu`) u otros idiomas reciben español, incluidos los controles Material. Para actualizar los textos, edita `app_es.arb` y ejecuta `flutter gen-l10n`. Consulta `lib/l10n/generado/traducciones_pendientes.json` y completa `app_qu.arb` con traducciones validadas por hablantes. Antes de habilitar `qu` en `lib/app/aplicacion.dart`, verifica el soporte de los delegados del SDK y proporciona respaldo en español para los controles sin traducción. Flutter genera los archivos locales mediante `l10n.yaml` durante `flutter pub get`.

### Servicios actuales y previstos

La aplicación usa Firestore para los perfiles. El catálogo remoto y Firebase Storage quedan pendientes. SQLite y archivos locales permitirán estudiar sin conexión. La sincronización utilizará identificadores únicos, control de conflictos y prevención de duplicados.

Cloud Functions mediará las consultas de IA y controlará permisos, consumo y cuotas desde el servidor.

## Configuración de desarrollo para HU-01

1. Solicita al equipo por canal privado los archivos de cliente `lib/firebase_options.dart` y `android/app/google-services.json` correspondientes a la app Android `pe.edu.unsaac.yachay_preu` de `yachaypreu-dev`. Ambos permanecen en disco, excluidos por Git. Antes de compartir, comprueba el proyecto, las restricciones de las claves de cliente y la ausencia de secretos de servidor. Nunca incorpores archivos de firma ni credenciales de servicio.
2. Verifica en la consola de desarrollo el proveedor Correo/Contraseña, la protección contra enumeración de correos, la plantilla y el enlace de restablecimiento y la base nativa `(default)`. El cliente usa los SDK reales. La configuración de emuladores en `firebase.json` se emplea únicamente para las pruebas de reglas.
3. Revisa las reglas activas de la base con el responsable. Las reglas locales **no se han desplegado**. Antes de probar con datos remotos, requiere una revisión y autorización separada para aplicar las restricciones. Si el servidor rechaza la lectura, la aplicación bloquea las rutas privadas.

### Sesión y perfiles

Firebase Auth restaura la identidad en Android mediante `authStateChanges()`. La aplicación espera una lectura de servidor de `users/{uid}` y observa cambios de perfil. Una lectura fallida permite reintentar o salir. Un perfil ausente permite indicar de nuevo el alias y completar la operación con la sesión del titular. Si se interrumpió el registro, inicia sesión con la cuenta ya creada. La transacción comprueba la existencia antes de escribir y conserva cualquier perfil válido. Un documento inválido requiere revisión privilegiada.

| Campo | Valor |
| --- | --- |
| `uid` | Identificador de Authentication idéntico al documento y al solicitante |
| `alias` | Texto no vacío de hasta 80 caracteres |
| `role` | `estudiante` al crear desde el cliente. Solo un operador privilegiado puede asignar `administrador`. |
| `createdAt` | Marca temporal de servidor |

Las reglas permiten lectura individual propia y creación propia con contraseña y esquema exacto. Deniegan listados, lecturas cruzadas, actualizaciones, borrados y cualquier otra ruta. El panel solo presenta información del propio perfil. Los permisos de cada futura operación administrativa deberán verificarse también en servidor. El cierre de sesión descarta el estado de perfil en Riverpod y devuelve a bienvenida. La aplicación exige red para validar el perfil tras reiniciar y no purga la caché en disco del SDK al salir.

### Administración de desarrollo

Un responsable con permisos mínimos de administración de datos debe verificar en Firebase Console el proyecto de desarrollo, la identidad del titular y el UID de la cuenta de prueba ya registrada. En Firestore, abrir `(default) → users → documento de ese UID`, comprobar que corresponde al titular y cambiar únicamente el campo de texto `role` a `administrador`. Registrar la autorización fuera del repositorio público. Verificar el panel y volver a `estudiante` al finalizar la prueba. Probar que el panel deja de estar disponible. No introducir excepciones de UID en reglas, claves privilegiadas en Flutter ni cuentas reales en las evidencias.

### Pruebas aisladas de reglas

Desde la raíz, con Node, Firebase CLI y Java 21 o posterior, ejecuta los siguientes comandos. El proyecto demo y el host local evitan operaciones sobre la base de desarrollo.

```bash
npm ci --prefix test/reglas --ignore-scripts
firebase emulators:exec --only firestore --project demo-yachaypreu "node --test test/reglas/perfiles.test.mjs"
```

Si el Java predeterminado es 17 y existe el JBR compatible de Android Studio, antepón `PATH=/opt/android-studio/jbr/bin:$PATH` solo al comando de Firebase. La suite reinicia los datos del emulador demo. Resultados locales de esta fase: cinco pruebas de reglas aprobadas. Ver los [pendientes de aceptación](PLAN_TRABAJO.md#fase-2--firebase-y-perfiles).

## Instalación y ejecución

El entorno inicial reportado usa Arch Linux, Flutter 3.50.1 y Dart 3.14.0. El proyecto declara Dart `^3.14.0`. Prepara Git, Flutter con Dart, Android SDK con ADB, un JDK compatible con Java 17 y un emulador o teléfono con depuración USB autorizada.

Para reproducir esta fase durante la revisión, usa la copia local en `feature/firebase-auth` desde `flutter pub get`. En una copia nueva, tras incorporar esta fase a la rama de integración, restaura los archivos locales antes de ejecutar Flutter. Luego, ejecuta lo siguiente y corrige las incidencias de Android que indique Flutter.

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

La suite de acceso incluye 4 pruebas unitarias y 19 de widgets. Cubre validación, navegación y retorno, sesión restaurada, errores de credenciales, reintento de perfil, restricción por roles, salida, visibilidad de claves, respaldo al español, etiquetas y controles táctiles, teclado simulado y texto al 200 % en 320 × 480. Para E4 se requieren al menos diez pruebas unitarias o de widget y una de integración.

## Hoja de ruta

- **E3.** Avance funcional del 50 % con autenticación, navegación, diseño de interfaz, CRUD de cursos y temas y validación en Android físico.
- **E4.** Ocho historias, dos roles, backend desplegado, estudio offline, sincronización, dos idiomas, accesibilidad, pruebas, documentación y APK release firmado.
- **E5.** Demostración en vivo de diez minutos y defensa individual de cinco minutos por integrante.
- **Después del MVP.** Reservar los pagos reales para esta fase. Preparar la publicación en Google Play y evaluar los planes Free y Premium y paquetes de créditos de IA.

Consulta el [plan de trabajo](PLAN_TRABAJO.md) para revisar criterios y entregables, la [bitácora](BITACORA.md) para retomar el último avance y la [guía de desarrollo](AGENTS.md) para colaborar desde ramas `feature/*` hacia `develop`. La rama estable es `main`.

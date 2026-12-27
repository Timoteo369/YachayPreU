# Plan de trabajo · YachayPreU

Trabajo Integrador de Desarrollo de Software II · 2026-II. La primera fase de acceso tiene cuatro vistas con validación local. Todas las historias y entregas mantienen criterios pendientes. Las prioridades indican el orden de trabajo propuesto y cualquier integrante puede continuar una historia.

## Fuentes y alcance de E2

### Acceso a los originales académicos

Los permisos de redistribución siguen pendientes. Solicita la consigna al docente en el aula virtual del curso y la versión entregada de E2 al equipo por un canal privado autorizado. Guarda las copias en estas rutas locales exactas.

- `docs/academico/Consigna_Trabajo_Integrador_DSII_2026-II.pdf`
- `docs/academico/Propuesta_Tecnica_E2_YachayPreU.docx`

Comprueba ambas rutas con `git check-ignore -v docs/academico/*`. Mantén los originales fuera del repositorio público y evita adjuntarlos a incidencias o pull requests. Antes de cambiar las exclusiones, confirma y documenta los permisos de cada archivo.

### Referencias

Consigna académica oficial · UNSAAC, IF616BIN. Consultar §4 para validación, §5 para ODS, §6 para hitos, §7 para informe, §8 para mínimos y §§9–10 y anexos B y C para evaluación e integridad. Confirmar fechas en el aula virtual y registrar cada entrega en el aula y el repositorio antes de las 23:59.

**ODS 4, meta 4.3, indicador 4.3.1.** Tasa de participación de jóvenes y adultos en educación y formación formal y no formal en los últimos 12 meses, desglosada por sexo. Justificar el problema de los postulantes del Cusco con datos citados en APA 7. Contrastar los resultados con el indicador y documentar limitaciones. Las sesiones de práctica solo miden actividad en la aplicación.

La propuesta técnica original de E2 define el MVP para postulantes a la UNSAAC. La consigna §6 pide el Anexo 01 completo, prototipo navegable en Figma, diagramas C4, modelo de datos y backlog priorizado. El DOCX incluye diagramas y una captura de Figma. Queda pendiente comprobar la navegación interactiva, la aprobación y las evidencias de entrega.

Consultar la [matriz de trazabilidad](#matriz-de-trazabilidad), los [requisitos funcionales](#requisitos-funcionales), los [requisitos no funcionales](#requisitos-no-funcionales) y las [historias originales](#historias-originales). Todos los resultados de aceptación del producto siguen pendientes. Las pruebas citadas son casos diseñados en E2.

## Diferencias y decisiones de alcance

| Contraste | Resolución para el plan |
| --- | --- |
| Consigna §§6 y 8 frente a E2 | El curso exige dos CRUD en E3. E2 especifica cursos y temas como mínimo en RF-14 y PB-03/04. Completar además la gestión de recursos para E4. La consigna exige ocho historias y E2 define su contenido. |
| Plan provisional frente a E2 | Se restituyen los ID con guion y los criterios de §6.8. HU-01 incluye privacidad y privilegios. HU-03 exige permisos de descarga. HU-06 distingue práctica de dominio demostrado. Recuperación de descargas y confirmación o reintento de reportes son mejoras del plan previo. |
| AGENTS.md frente a E2 | Riverpod está en RNF-02. SQLite, Firebase y Cloud Functions figuran en §§6.19–6.25. Son decisiones del proyecto. La consigna admite alternativas. Aplicar la política preliminar de §6.22 y verificar conflictos con OFF-04. |
| Tutor y administración | La advertencia y el reporte son originales de RF-13. Publicar, despublicar y retirar pertenecen a HU-08 y PB-15. La retirada del catálogo local al sincronizar es una comprobación adicional. Distinguir la publicación de recursos de la distribución en tienda. |
| E2 y ampliaciones comerciales | E2 contempla cuotas técnicas y costos (RNF-15), excluye pagos y difiere EV-01 a EV-06. Premium, paquetes de créditos, suscripción y lanzamiento en Google Play son posteriores. La prueba interna en tienda es deseable según la consigna. El APK release firmado sigue siendo obligatorio. |

La propuesta incluye cinco testimonios anonimizados sin constancias de consentimiento. Acreditar fecha, modalidad y consentimiento antes de computarlos como entrevistas. Revisar la declaración de IA del Anexo D de E2, completar el registro y firmar el Anexo C de la consigna.

## Decisiones aprobadas sobre E2

Estas decisiones rigen la implementación y la aceptación del MVP. Las tablas de requisitos y las fichas mantienen el texto de la propuesta para poder cotejarlo.

| Referencia original | Decisión aprobada | Verificación prevista |
| --- | --- | --- |
| RF-10 · §6.3, tabla 7, y HU-06/CA-01–02 | Aunque el RF dice «pregunta oculta», mostrar primero la pregunta. Mantener la respuesta oculta hasta que el estudiante solicite revelarla. | UT-08 y CP-F09. Comprobar que solo se pueda autoevaluar después de revelar la respuesta. |
| RF-16 · §§6.9–6.10 | La matriz original omite el idioma en sus filas. RF-16 se aplica a HU-01–HU-08, incluidos ambos roles. | Con RNF-09 y BT-04, registrar por historia el cambio español ↔ quechua, los mensajes y estados principales y, donde corresponda, la etiqueta de idioma del recurso. |
| CP-F15 · §§6.26–6.27 | El caso figura bajo HU-03 en la tabla 30. Se conserva el vínculo doble de la tabla 36 con HU-03 y HU-08 por licencia y publicación de recursos. | HU-08/CA-06 y RF-14. Bloquear la publicación sin fuente o permiso e indicar el motivo. HU-03/CA-01 y CA-05, RF-05 y RF-08. Verificar que el estudiante no acceda al recurso rechazado y que la descarga respete la licencia incluso tras publicarlo. |
| HU-05, HU-06 y HU-07 · tablas 11 y 13 | Conservar P0 — Alta para las tres historias. PB-09 (tarjetas), PB-10 y PB-11 (práctica y progreso) y PB-12 (tutor) conservan P1 como tareas. Las ocho historias pertenecen al MVP, incluida HU-04 con P1. | El orden de las fases responde a dependencias. Preparar identidad y catálogo antes de las tarjetas, las tarjetas antes de la práctica y el backend seguro antes del tutor. Comprobar las ocho historias en E4. |

## Fases y dependencias

En preparación, iniciar también los trabajos técnicos de sincronización, seguridad, traducción y tutor para reducir el riesgo de concentrarlos en E4. En E3 priorizar PB-01 a PB-04 y PB-15. Para E4, enlazar favoritos y tarjetas con la cuenta y el catálogo, y derivar el progreso de las sesiones de práctica. Validar el recorrido acceso → curso → tema → recurso → práctica → progreso.

| Fase | Prioridad | Trabajo y condición de salida |
| --- | --- | --- |
| Preparación | Alta | Validar las rutas propuestas a partir de los 24 PNG y recuperar el prototipo navegable, confirmar permisos de contenido y preparar un Android físico. Definir modelo de datos, permisos y política de conflictos antes de implementar persistencia. |
| E3 | Alta | Preparar Firebase de desarrollo, navegación y sesión. Implementar el diseño de interfaz, completar HU-01 y el CRUD de cursos y temas de HU-08. Verificar ambos CRUD con un administrador y ejecutar el recorrido en Android físico. |
| E4 · aprendizaje | Alta | Con catálogo e identidad disponibles, completar HU-02–HU-06 y recursos de HU-08. Incorporar almacenamiento local y sincronización junto con cada operación persistente. |
| E4 · tutor y entrega | Alta | Con autenticación y Cloud Functions disponibles, completar HU-07. Desplegar el backend, validar el conjunto, firmar el APK y reunir entregables y evidencias. |
| E5 | Alta | Sobre la versión validada de E4, ensayar la demostración y la defensa individual. |
| Publicación y monetización | Posterior | Validar distribución, privacidad y seguridad antes del lanzamiento. Incorporar compras en una evolución independiente del MVP. |

## Fase 2 · Firebase y perfiles

**HU-01 y E3 parciales.** Esta fase actualiza el estado histórico de acceso local. Hay repositorios Firebase y protección de rutas con Riverpod y GoRouter. La aplicación conserva la identidad mediante el SDK y requiere verificación remota del perfil antes del ingreso. Las pruebas Flutter sustituyen los repositorios. Las reglas se probaron en Firestore local. Faltan pruebas con servicios reales y Android.

| Criterio y alcance | Comprobación local | Evidencia pendiente |
| --- | --- | --- |
| HU-01/CA-01 · RF-01, RF-03 · CP-F01, UT-01–02 | Registro válido e inválido, doble envío, fallo parcial y recuperación sin recrear la cuenta. Reglas de creación de estudiante. | Comprobar en desarrollo la cuenta, el UID, el rol y el reingreso tras interrupción. |
| HU-01/CA-02 y CA-03 · RF-01, RF-03 · CP-F02 | Acceso válido, credenciales incorrectas, fallo de red, restauración, perfil inválido y rutas por rol. | Reiniciar en Android con ambos roles, comprobar cambios de rol y denegación al estudiante. |
| HU-01/CA-04 · RF-02 · CP-F03 | Solicitud al repositorio y mensaje neutro. | Validar correo real de desarrollo, enlace, cambio de clave y respuesta equivalente ante dirección desconocida. |
| HU-01/CA-05 · RF-01 | Salida desde perfil, pérdida de sesión y bloqueo de ruta privada directa. | Verificar retorno, reinicio y cambio de cuenta en Android físico. |
| HU-01/CA-06 · RF-03, RF-18 · SEG-01–02 | Aviso provisional en perfil y reglas locales contra lecturas cruzadas y elevación de rol. | Aprobar los textos legales y verificar las reglas efectivas tras despliegue autorizado. SEG-01 sobre flashcards continúa pendiente. |

RNF-02–05, RNF-08–11 y RF-16 requieren revisión de integración, privacidad, navegación, accesibilidad y traducción al quechua. Se aprobaron 23 pruebas Flutter y cinco casos de reglas. El panel de HU-08 es una entrada básica. Faltan los dos CRUD y la demostración física de E3. El registro público requiere aprobación de términos y aviso de privacidad, mecanismo legal de aceptación y gestión de datos, restricciones de cliente, revisión de configuración y pruebas con cuentas sintéticas.

## Fase 1 · Arquitectura y acceso local (antecedente)

**Evidencia reportada por el equipo en Pixel_4, Android API 35.** El APK debug se compiló correctamente en 29 segundos, se instaló y se ejecutó en el emulador. Se verificaron visualmente bienvenida, inicio de sesión, registro y recuperación. También se comprobaron la navegación y los mensajes de autenticación pendiente.

**RNF-08.** Se mantuvieron los iconos claros de la barra de estado en bienvenida y se configuraron iconos oscuros en los tres formularios. Falta repetir la comprobación visual tras el ajuste, incluido el retorno a bienvenida. En esta fase quedaban pendientes HU-01, la integración de Firebase Authentication, la validación en Android físico y las traducciones al quechua (RF-16, RNF-09).

**Estado parcial de HU-01.** Están disponibles bienvenida, inicio de sesión, registro y recuperación con [cuatro rutas nombradas](README.md#estado-actual). Las pruebas verifican la interfaz local. La aceptación de HU-01 requiere conectar Firebase Authentication, comprobar los permisos y ejecutar los casos del producto.

| Referencia | Evidencia local en esta fase | Pendiente para aceptar |
| --- | --- | --- |
| RF-01 y RF-02 · CA-01 a CA-05 | `test/validacion_test.dart` y `test/widget_test.dart` cubren campos obligatorios, correo, mínimo de ocho caracteres en registro, confirmación, retorno y aviso de operación pendiente. | Ejecutar CP-F01–F03 sobre cuentas de prueba, validar recuperación sin enumeración, cerrar sesión y denegar acceso privado. |
| RF-03 y RF-18 · CA-06 | El registro valida la casilla y muestra una explicación del aviso pendiente. | Publicar textos legales aprobados, ofrecer acceso desde cuenta y verificar roles y permisos en el servidor. |
| RNF-02 y RNF-03 | Material 3, Riverpod, validadores independientes y cuatro rutas con go_router. | Integrar la capa remota y verificar al menos seis pantallas y el recorrido completo. |
| RNF-08 y RNF-10 | Pruebas de controles táctiles y etiquetas, errores locales, texto al 200 % y teclado simulado a 320 × 480. | Verificar contraste, TalkBack, foco y teclado real en Android. Cubrir carga, fallos y reintentos cuando exista el servicio. |
| RF-16 y RNF-09 | ARB de español y catálogo quechua pendiente. Se verificó el respaldo en español para quechua y un idioma desconocido. | Validar las traducciones y los controles del sistema antes de habilitar el cambio de idioma. |

La suite aprobó 3 pruebas unitarias y 9 de widgets. RNF-11 aún requiere una prueba de integración. Las pruebas locales no acreditan la ejecución de CP-F01–F03 contra un backend.

## Matriz de trazabilidad

La tabla conserva los RF específicos de E2 §6.27 (tabla 36) y explicita RF-16 como requisito transversal aprobado en cada fila. Los intervalos de pruebas se expanden cuando es necesario para identificar CP-F15. La columna de diseños propone correspondencias con archivos actuales, sin extensión. Los casos de §6.26 son una selección y no cubren por sí solos todos los criterios. Al ejecutar, registrar en la bitácora la combinación de historia y criterio (por ejemplo, HU-07/CA-03), RF o RNF, ID de prueba, dispositivo, versión, resultado esperado y observado, estado y enlace a evidencia anonimizada.

| Historia | RF originales | Pruebas previstas en E2 | PNG relacionados |
| --- | --- | --- | --- |
| HU-01 | RF-01, RF-02, RF-03, RF-18 · transversal RF-16 | CP-F01–F03; UT-01–02; SEG-01–02 | bienvenida, login, registro, recuperar, perfil |
| HU-02 | RF-04, RF-06 · transversal RF-16 | CP-F04–F05; UT-03–04 | inicio, cursos, temas, sin_resultados |
| HU-03 | RF-05, RF-08, RF-17 · transversal RF-16 | CP-F06 y CP-F15; OFF-01 | detalle_recurso, sin_conexion |
| HU-04 | RF-07, RF-15 · transversal RF-16 | CP-F07; UT-05; IT-01 | favoritos |
| HU-05 | RF-09, RF-15 · transversal RF-16 | CP-F08; UT-06–07; OFF-02–04 | tarjetas, nueva_tarjeta |
| HU-06 | RF-10, RF-11, RF-15 · transversal RF-16 | CP-F09–F10; UT-08–10 | practica, resultado_practica, progreso |
| HU-07 | RF-12, RF-13 · transversal RF-16 | CP-F11–F12; IT-03; SEG-03–04 | tutor_ia, ia_error |
| HU-08 | RF-03, RF-14 · transversal RF-16 | CP-F13, CP-F14 y CP-F15; SEG-02 | admin, admin_editor |

Completar la cobertura prevista con IT-02 para HU-05, UT-11 para HU-07, UT-12 para HU-08 y OFF-05 para aislamiento de cuentas. Verificar RNF-01 a RNF-12 en los flujos aplicables de las ocho historias, RNF-13 en HU-03 y HU-08, RNF-14 en HU-03 y RNF-15 en HU-07. Las evidencias previstas por RNF figuran debajo.

## Requisitos funcionales

E2 §6.3, tablas 6 y 7. Para interpretar RF-10 y aplicar RF-16, consultar las [decisiones aprobadas](#decisiones-aprobadas-sobre-e2). Se conserva la comprobación mínima de cada RF.

| Código | Descripción del requisito | Comprobación mínima |
| --- | --- | --- |
| RF-01 | Registro, inicio de sesión y cierre de sesión de estudiantes. | Una cuenta registrada puede acceder con credenciales válidas y cerrar sesión sin mantener acceso privado. |
| RF-02 | Recuperación de contraseña por mecanismo seguro. | El usuario puede iniciar el restablecimiento y recibe confirmación de la solicitud sin revelar si existe una cuenta. |
| RF-03 | Gestión de roles: estudiante y administrador. | Las operaciones administrativas no pueden ejecutarse desde una cuenta de estudiante, incluso modificando peticiones. |
| RF-04 | Explorar el catálogo de asignaturas y temas asociados al temario de admisión usado como referencia. | El estudiante puede navegar desde curso hasta tema y consultar su lista de recursos. |
| RF-05 | Consultar recursos educativos autorizados: documentos, fichas de ejercicios y enlaces a videos. | Desde un tema se abre un recurso disponible y se informa si requiere conexión. |
| RF-06 | Buscar o filtrar recursos por curso, tema o título. | Una búsqueda muestra coincidencias, estado vacío y control de errores. |
| RF-07 | Agregar y retirar recursos de la lista personal de favoritos. | Los favoritos se mantienen entre sesiones autenticadas y pertenecen al estudiante actual. |
| RF-08 | Descargar y consultar sin conexión materiales cuya licencia permita almacenamiento local. | Un documento previamente descargado se abre sin conexión; no se descarga contenido con derechos incompatibles. |
| RF-09 | Crear, modificar, eliminar y organizar flashcards propias por curso o tema. | Los cambios en preguntas y respuestas se reflejan en la colección privada del estudiante. |
| RF-10 | Ejecutar sesiones de recuerdo activo con pregunta oculta/respuesta revelada y autoevaluación. | El estudiante revela la respuesta, marca su nivel de recuerdo y termina la sesión. |
| RF-11 | Registrar sesiones y visualizar avance por curso o tema. | El historial presenta tarjetas practicadas y resultados, diferenciando actividad de dominio demostrado. |
| RF-12 | Permitir consultas textuales al tutor IA sobre contenidos académicos. | Se envía una pregunta válida y se muestra respuesta o error controlado; sin conexión se explica la limitación. |
| RF-13 | Permitir señalar respuestas del tutor IA que resulten incorrectas y mostrar aviso de verificación. | Toda respuesta del tutor tiene advertencia educativa y control para reportar problemas. |
| RF-14 | Administrar cursos, temas y recursos mediante operaciones de creación, lectura, actualización y eliminación. | Un administrador realiza CRUD sobre al menos cursos y temas; el estudiante solo puede consultar lo publicado. |
| RF-15 | Guardar localmente favoritos, flashcards y progreso; sincronizarlos al recuperar la conectividad. | Los cambios locales se preservan sin señal y posteriormente se sincronizan con control básico de duplicados. |
| RF-16 | Cambiar el idioma de la interfaz entre español y quechua. | Las principales pantallas y sus estados aparecen en el idioma seleccionado; el contenido académico se etiqueta por idioma. |
| RF-17 | Utilizar el servicio de archivos del dispositivo para guardar y abrir recursos autorizados. | La aplicación abre un material descargado mediante almacenamiento local en un Android físico. |
| RF-18 | Proporcionar al usuario información de privacidad y acceso al estado de la cuenta. | El aviso de privacidad es consultable y las operaciones privadas requieren autenticación. |

## Requisitos no funcionales

E2 §6.4, tabla 8. RNF-14 es una meta interna de rendimiento. Las evidencias de la última columna están pendientes.

| Código | Atributo | Criterio de calidad | Evidencia prevista |
| --- | --- | --- | --- |
| RNF-01 | Compatibilidad | Flutter 3.x estable, Dart 3 null safety; aplicación ejecutable en Android 8.0 o superior en dispositivo físico. | Compilar e instalar APK de prueba en Android compatible. |
| RNF-02 | Arquitectura | Separación entre presentación, dominio y datos; gestión de estado con Riverpod; estructura documentada. | Revisión de paquetes, dependencias y diagrama de componentes. |
| RNF-03 | Navegación | Al menos seis pantallas con rutas nombradas y un flujo completo de extremo a extremo. | Prueba de navegación desde autenticación hasta práctica y progreso. |
| RNF-04 | Seguridad | HTTPS; reglas de autorización en backend; mínimo privilegio; secretos de IA solo en servidor. | Intentos de acceso cruzado y revisión de repositorio sin secretos. |
| RNF-05 | Privacidad | Usar datos sintéticos o anonimizados para pruebas; publicar aviso de privacidad; recopilar solo datos necesarios. | Revisión del esquema y de la información presentada al usuario. |
| RNF-06 | Modo offline | Disponibilidad de materiales descargados, flashcards y progreso local; tutor IA y videos remotos pueden requerir internet. | Prueba en modo avión y posterior reconexión. |
| RNF-07 | Sincronización | Evitar pérdida silenciosa, duplicación y mezcla entre usuarios; definir política ante conflictos. | Caso de cambio offline, reconexión y verificación de datos de la cuenta. |
| RNF-08 | Accesibilidad | Material 3, contraste legible, etiquetas Semantics, escalado de texto y objetivos táctiles mínimos de 48 dp. | Revisión manual con escalado de texto y herramientas de accesibilidad. |
| RNF-09 | Internacionalización | Interfaz disponible en español y quechua; validar traducciones antes de la entrega. | Cambiar idioma y revisar las pantallas y mensajes principales. |
| RNF-10 | Experiencia de usuario | Estados de carga, vacío, error y desconexión en flujos principales; mensajes comprensibles. | Pruebas con respuestas vacías, lentitud y falla de red. |
| RNF-11 | Calidad automatizada | flutter analyze sin errores; código formateado; al menos diez pruebas unitarias/widget y una de integración. | Adjuntar registros de análisis y ejecución de pruebas. |
| RNF-12 | Despliegue | APK release firmado, backend desplegado, video de hasta cinco minutos y demostración en Android físico. | Instalación y ejecución verificable en dispositivo. |
| RNF-13 | Contenidos de terceros | Licencia, autorización o enlaces legítimos para PDFs, libros, imágenes y videos; atribución de recursos. | Inventario de recursos, licencias y fuentes antes de publicar. |
| RNF-14 | Rendimiento (meta interna) | Para material ya almacenado localmente, intentar tiempos de apertura de hasta 3 segundos en al menos 9 de 10 ensayos sobre el dispositivo de prueba. | Medir y reportar los tiempos; es una meta propuesta, no un mínimo del docente. |
| RNF-15 | Costos de IA | Aplicar cuotas por cuenta, límites de tokens/consultas y tratamiento de errores por agotamiento del servicio. | Ensayar límite de cuota y mensaje controlado al usuario. |

## Historias originales

E2 §6.8, tabla 11 y fichas completas. Cada CA se identifica dentro de su propia historia. Se conserva la prioridad preliminar de la ficha.

### HU-01. Acceso seguro y gestión básica de cuenta

Actor: Estudiante · Prioridad: P0 — Alta

Requisitos asociados: RF-01, RF-02, RF-03, RF-18

Historia: Como estudiante preuniversitario, quiero crear una cuenta, iniciar y cerrar sesión y recuperar mi acceso para conservar mis datos académicos de forma segura.

Precondición: No requiere cuenta para registrarse; para acceder a contenido privado, la sesión debe estar autenticada.

Criterios de aceptación:

- CA-01. Dado un formulario de registro válido, cuando el estudiante envía sus datos, entonces el sistema crea una cuenta con rol estudiante y confirma el resultado.
- CA-02. Dadas credenciales válidas, cuando inicia sesión, entonces accede a las funcionalidades permitidas según su rol.
- CA-03. Dadas credenciales incorrectas, cuando intenta iniciar sesión, entonces recibe un mensaje de error que no revela datos privados.
- CA-04. Dado el formulario de recuperación, cuando solicita restablecer la contraseña, entonces el sistema inicia un proceso seguro sin confirmar públicamente si el correo está registrado.
- CA-05. Dada una sesión iniciada, cuando el usuario cierra sesión, entonces deja de tener acceso a pantallas y datos privados sin volver a autenticarse.
- CA-06. Dado cualquier perfil autenticado, cuando consulta los apartados de cuenta, entonces puede acceder al aviso de privacidad; ningún estudiante puede otorgarse el rol administrador.
### HU-02. Exploración y búsqueda del catálogo académico

Actor: Estudiante · Prioridad: P0 — Alta

Requisitos asociados: RF-04, RF-06

Historia: Como estudiante, quiero explorar cursos y temas y buscar recursos por título o categoría para encontrar rápidamente contenido relevante para mi preparación a la UNSAAC.

Precondición: Existen cursos y temas publicados por un administrador.

Criterios de aceptación:

- CA-01. Dado el catálogo, cuando el estudiante accede, entonces visualiza únicamente los cursos y temas publicados y la estructura utilizada como referencia académica.
- CA-02. Dado un curso publicado, cuando lo selecciona, entonces puede navegar hasta sus temas y recursos asociados.
- CA-03. Dada una búsqueda por palabra clave o filtro, cuando la aplica, entonces se muestran solamente las coincidencias pertinentes por título, curso o tema.
- CA-04. Dada una búsqueda sin coincidencias, cuando termina, entonces se presenta un estado vacío comprensible y la opción de ajustar la consulta.
- CA-05. Dado un fallo al obtener el catálogo, cuando ocurre, entonces se comunica el error y se ofrece reintentar sin bloquear el resto de la aplicación.
### HU-03. Consulta de recursos y lectura sin conexión

Actor: Estudiante · Prioridad: P0 — Alta

Requisitos asociados: RF-05, RF-08, RF-17

Historia: Como estudiante, quiero abrir materiales, ejercicios y videos desde cada tema y conservar archivos permitidos para estudiar aun cuando no disponga de conexión.

Precondición: El recurso está publicado; su uso respeta los permisos o licencias correspondientes.

Criterios de aceptación:

- CA-01. Dado un tema publicado, cuando selecciona un recurso autorizado, entonces puede visualizarlo o abrir su enlace legítimo.
- CA-02. Dado un archivo con permiso de descarga, cuando el usuario solicita guardarlo, entonces se almacena localmente y queda identificado como disponible sin conexión.
- CA-03. Dado un archivo descargado, cuando el dispositivo está en modo avión, entonces el estudiante puede abrirlo sin solicitar acceso al servidor.
- CA-04. Dado un video alojado externamente o recurso no descargable, cuando se intenta abrir sin internet, entonces la aplicación explica que requiere conexión.
- CA-05. Dado un recurso sin permisos de reproducción local, cuando se muestra su ficha, entonces no se ofrece descarga no autorizada ni se almacena el contenido ilegalmente.
### HU-04. Gestión de biblioteca de favoritos

Actor: Estudiante · Prioridad: P1 — Alta

Requisitos asociados: RF-07, RF-15

Historia: Como estudiante, quiero agregar o retirar materiales de mis favoritos para acceder fácilmente a los recursos que utilizo con mayor frecuencia.

Precondición: El estudiante inició sesión y existe al menos un recurso publicado.

Criterios de aceptación:

- CA-01. Dado un recurso, cuando el estudiante lo marca como favorito, entonces aparece en su biblioteca personal sin duplicarse.
- CA-02. Dado un recurso marcado, cuando retira la marca, entonces desaparece de su listado de favoritos.
- CA-03. Dado un favorito guardado, cuando el estudiante cierra sesión y vuelve a ingresar, entonces se conserva su selección.
- CA-04. Dada una modificación realizada sin internet, cuando la conectividad se restablece, entonces se sincroniza sin crear duplicados ni perder la acción confirmada.
- CA-05. Dadas dos cuentas distintas en el mismo dispositivo, cuando cambia la sesión, entonces una cuenta no puede consultar los favoritos privados de la otra.
### HU-05. Creación y edición de flashcards personales

Actor: Estudiante · Prioridad: P0 — Alta

Requisitos asociados: RF-09, RF-15

Historia: Como estudiante, quiero crear, modificar, organizar y eliminar mis flashcards para repasar conceptos y fórmulas de acuerdo con mis necesidades.

Precondición: El estudiante dispone de una cuenta y al menos un curso o tema para clasificar tarjetas.

Criterios de aceptación:

- CA-01. Dado un curso o tema, cuando crea una tarjeta con pregunta y respuesta válidas, entonces aparece en su colección personal.
- CA-02. Dada una tarjeta propia, cuando modifica su pregunta, respuesta o clasificación, entonces el cambio queda guardado.
- CA-03. Dada una tarjeta propia, cuando confirma su eliminación, entonces deja de aparecer en el listado.
- CA-04. Dada una tarjeta con campos obligatorios vacíos, cuando intenta guardarla, entonces el sistema solicita completar los datos necesarios.
- CA-05. Dadas operaciones realizadas sin internet, cuando vuelve la conectividad, entonces las tarjetas se sincronizan sin mezclarse con las de otros usuarios.
### HU-06. Práctica de recuerdo activo y consulta de progreso

Actor: Estudiante · Prioridad: P0 — Alta

Requisitos asociados: RF-10, RF-11, RF-15

Historia: Como estudiante, quiero practicar con tarjetas, valorar qué tan bien recuerdo sus respuestas y consultar mi historial para identificar los temas que debo repasar.

Precondición: El estudiante cuenta con flashcards creadas y disponibles en su colección.

Criterios de aceptación:

- CA-01. Dado un conjunto de tarjetas, cuando inicia una sesión, entonces ve la pregunta sin mostrar inicialmente la respuesta.
- CA-02. Dada una tarjeta en práctica, cuando solicita revelar la respuesta, entonces puede verla y registrar su nivel de recuerdo.
- CA-03. Dada una sesión finalizada, cuando consulta el historial, entonces encuentra fecha, número de tarjetas revisadas y resultados por tema.
- CA-04. Dada una práctica sin conexión, cuando se completa, entonces los resultados se guardan localmente y se sincronizan al recuperar señal.
- CA-05. Dado el panel de progreso, cuando se presenta el avance, entonces distingue explícitamente actividad o autorreporte de dominio académico demostrado.
### HU-07. Consulta textual al tutor educativo con IA

Actor: Estudiante · Prioridad: P0 — Alta

Requisitos asociados: RF-12, RF-13

Historia: Como estudiante, quiero preguntar por texto al tutor IA y solicitar explicaciones sobre contenidos preuniversitarios para comprender conceptos o procedimientos que todavía no domino.

Precondición: Existe sesión activa, servicio de IA habilitado y conectividad de red.

Criterios de aceptación:

- CA-01. Dada una pregunta textual no vacía, cuando el estudiante la envía, entonces el backend seguro la procesa y presenta una respuesta o una falla controlada.
- CA-02. Dada una respuesta del tutor, cuando se muestra, entonces incorpora un aviso de que la IA puede equivocarse y recomienda verificar la información relevante.
- CA-03. Dada una respuesta incorrecta o problemática, cuando el estudiante selecciona reportarla, entonces queda registrada la observación conforme a la política de privacidad.
- CA-04. Dada una ausencia de internet, indisponibilidad del proveedor o cuota agotada, cuando intenta consultar, entonces recibe una explicación clara y la app no se bloquea.
- CA-05. Dada una solicitud al modelo, cuando es enviada, entonces la clave del proveedor permanece exclusivamente en el servidor y no se expone en Flutter ni en el repositorio.
- CA-06. Dada una pregunta por imagen, cuando el estudiante solicita usar esa modalidad, entonces la interfaz no la ofrece como parte del MVP; se mantiene como ampliación futura.
### HU-08. Administración de cursos, temas y materiales

Actor: Administrador · Prioridad: P0 — Alta

Requisitos asociados: RF-03, RF-14

Historia: Como administrador, quiero crear, modificar, publicar, despublicar y retirar cursos, temas y recursos para mantener organizada y actualizada la biblioteca educativa.

Precondición: El administrador tiene cuenta autenticada con privilegios asignados desde el backend.

Criterios de aceptación:

- CA-01. Dada una sesión administrativa válida, cuando crea o edita un curso o tema con datos completos, entonces el sistema conserva los cambios.
- CA-02. Dado un curso, tema o recurso, cuando el administrador cambia su estado a publicado, entonces queda visible para estudiantes en los listados correspondientes.
- CA-03. Dado un elemento en borrador o despublicado, cuando un estudiante consulta el catálogo, entonces no puede acceder a él como contenido publicado.
- CA-04. Dado un contenido publicado, cuando el administrador lo retira, entonces deja de aparecer para estudiantes y se mantiene la consistencia de sus referencias y relaciones.
- CA-05. Dada una cuenta estudiante, cuando intenta acceder a rutas u operaciones de administración, entonces el backend rechaza la operación incluso si manipula la petición.
- CA-06. Dada una carga o enlace de recurso, cuando se registra, entonces el administrador debe indicar su fuente y permiso de uso antes de habilitar su publicación.

### Aceptación transversal de E2

- Accesibilidad e interfaz: todas las pantallas previstas aplicarán Material 3, etiquetas Semantics, objetivos táctiles de 48 dp como mínimo, escalado de texto y estados de carga, vacío y error (RNF-08, RNF-10).
- Idiomas: la interfaz y los mensajes principales de cada historia estarán disponibles en español y quechua mediante RF-16; las traducciones deberán validarse antes de la entrega final (RNF-09).
- Offline y sincronización: se podrá consultar contenido descargado y conservar favoritos, tarjetas y progreso localmente; la IA y los videos remotos dependen de conexión (RNF-06, RNF-07).
- Seguridad: las reglas del backend verificarán los roles, las operaciones estarán protegidas mediante HTTPS y las credenciales del servicio de IA no se incorporarán al código del cliente (RNF-04, RNF-05).
- Calidad y despliegue: todas las historias deberán ser demostrables en Android físico, cumplir los casos de prueba que se definirán y contribuir al mínimo de diez pruebas unitarias/widget y una prueba de integración (RNF-01, RNF-03, RNF-11, RNF-12).
- Legalidad y costos: los recursos deben contar con permiso o enlaces legítimos, y el uso del tutor IA estará limitado por cuotas presupuestadas (RNF-13, RNF-15).

## Referencias de interfaz

El Anexo C de E2 contiene 21 pantallas (figuras 17–37). La matriz anterior vincula esos 21 diseños con los PNG del [índice actual](docs/diseno/mockups/indice.json). Se conservaron 18 y se actualizaron bienvenida, perfil y tutor IA. El perfil también participa en HU-01 y los estados sin conexión, sin resultados y error de IA se reutilizan según RNF-10.

| Diseño posterior | Recorrido propuesto | Límite académico |
| --- | --- | --- |
| [Premium](docs/diseno/mockups/premium.png) | Perfil → Premium | Comparación ilustrativa. El estudio básico sigue disponible en Free. |
| [Consumo IA](docs/diseno/mockups/consumo_ia.png) | Perfil o tutor → consumo IA → Premium | Barra ilustrativa. Probar cuota agotada en HU-07/CA-04 sin exigir compra. |
| [Suscripción](docs/diseno/mockups/suscripcion.png) | Premium → suscripción | Gestión comercial y verificación de compras reservadas para después del MVP. |

El editor de recursos ilustra fuente y permiso. Faltan evidencias interactivas de CRUD de cursos y temas, rechazo por rol, cambio de visibilidad, recepción del reporte de IA, edición y eliminación de tarjetas y sincronización. Verificar que los accesos comerciales del perfil y tutor conserven las acciones académicas, la advertencia de error y el reporte.

Seguir la [guía visual](docs/diseno/mockups/README.md). Implementar widgets Flutter adaptables e interactivos con navegación, validación y estados reales. Los PNG estáticos no acreditan un prototipo navegable ni pantallas implementadas. Validar los recorridos Perfil → Premium → Suscripción y Perfil o Tutor → Consumo IA → Premium con datos simulados si se muestran en el MVP.

## Hitos según la consigna (§6, página 4)

- **E3 · semana 13, 07–11 dic, 15 %.** Avance funcional del 50 % con autenticación, navegación, CRUD de dos entidades, diseño de interfaz y despliegue en dispositivo físico. RF-14 identifica cursos y temas como mínimo verificable. Registrar modelo, versión Android y evidencia de cada operación.
- **E4 · semana 15, 21–24 dic, 40 %.** Producto completo, backend desplegado, pruebas, accesibilidad, APK firmado, repositorio, manuales, video y póster. Adjuntar el Anexo B firmado y comprobar los mínimos siguientes.
- **E5 · semana 16, 28–30 dic, 15 %.** Demostración en vivo de diez minutos en dispositivo físico y defensa individual del código de cinco minutos por integrante. Preparar a cada persona para explicar cualquier módulo. Reservar el emulador como respaldo.

## Verificación transversal de E4

- Usar Flutter 3.x estable y Dart 3 con null safety en Android físico 8.0 o superior. Documentar carpetas por capas y justificar Riverpod. Demostrar un flujo completo de principio a fin. Verificar registro, inicio, recuperación y cierre de sesión, reglas de acceso, HTTPS, aviso de privacidad y ausencia de credenciales en Git.
- Comprobar Material 3, carga, vacío, error, contraste, objetivos táctiles de 48 dp, escalado y etiquetas Semantics. Verificar formato y `flutter analyze` sin errores. Registrar por caso el resultado esperado y el obtenido. Probar el APK release firmado e instalable contra el backend en producción.

- Demostrar las ocho historias con los dos roles humanos, estudiante y administrador. Registrar al menos seis pantallas con rutas nombradas y probar navegación, retorno y restricciones de acceso.
- Desplegar el backend y probar persistencia SQLite y servicio de archivos del dispositivo. En modo avión, reiniciar, abrir material guardado y editar tarjetas. Reconectar y repetir la sincronización. Verificar identificadores únicos, ausencia de duplicados y resolución documentada de ediciones concurrentes y borrados.
- Recorrer los flujos en español y quechua. Verificar legibilidad, contraste, ampliación de texto y navegación con lector de pantalla. Probar errores de permisos y recuperación sin pérdida de datos.
- Aprobar al menos diez pruebas unitarias o de widget y una de integración. Conservar resultados reproducibles. Configurar firma de distribución y verificar la firma, instalación y ejecución del APK release.
- Entregar manual de usuario, manual técnico, informe ICACIT completo según Anexo 01 en PDF y DOCX (25–35 páginas sin anexos, mínimo diez fuentes APA 7, C4 y modelo de datos), video de hasta cinco minutos y póster.

## Evidencias académicas pendientes

Obtener consentimiento informado antes de las sesiones. Realizar pruebas de usabilidad con cinco usuarios, documentar tareas, dificultades y ajustes, y acreditar al menos cinco entrevistas o quince encuestas con consentimiento. Usar datos sintéticos o anonimizados. Declarar herramientas de IA, fines y secciones afectadas en el Anexo C firmado y adjunto al informe. Completar capturas y créditos del README, atribuciones y licencias, tablero actualizado y actas de asesorías de las semanas 8 y 12. Vincular evidencias verificables de cada hito con la bitácora, protegiendo los datos personales.

Acreditar por cada integrante al menos quince commits significativos y un pull request propio. Verificar integración mediante revisión de pull requests. Revisar historial y enlaces reales al cierre.

## Evolución posterior

**Google Play.** Revisar el identificador Android definitivo antes de publicar. Preparar un Android App Bundle firmado, política de privacidad, eliminación de cuenta y datos, revisión de los controles de contenido y del reporte de IA ya previstos en HU-07. Probar la distribución y verificar instalación, actualización y eliminación de datos.

**Modelo freemium.** Free ofrecerá materiales y videos, flashcards, recuerdo activo y progreso gratuitos con cuota básica de IA. Premium ampliará tokens y consultas. Evaluar paquetes adicionales de créditos IA. Los tres diseños ya disponibles ilustran la evolución comercial. La barra de consumo es ilustrativa.

El backend será la única autoridad sobre cuotas. Registrar consumo por cuenta y operación, aplicar límites, controlar costos y comprobar renovaciones y reintentos. Integrar Google Play Billing para compras digitales y suscripciones cuando corresponda, con validación en servidor. Quedan abiertos precios, cantidades de tokens y proveedor de IA. El MVP académico excluye pagos reales.

# Guía de desarrollo de YachayPreU

## Antes de editar

Lee [el plan](PLAN_TRABAJO.md) y la última entrada de la [bitácora](BITACORA.md). Comprueba la rama y los cambios locales con `git status -sb`. Respeta el trabajo en curso. Cualquier integrante puede retomar una historia desde el último paso documentado.

Mantén `main` estable. Crea ramas `feature/<descripcion-breve>` desde `develop` actualizado y dirige los pull requests a `develop`. Reserva la integración en `main` para versiones revisadas. Haz commits significativos y trazables a una historia o tarea. Registra la autoría real y espera autorización expresa para commit, push o merge.

Aplica la [consigna académica oficial](PLAN_TRABAJO.md#acceso-a-los-originales-académicos) como fuente oficial. Conserva los 18 RF, 15 RNF y ocho historias de E2. Usa la [propuesta E2](PLAN_TRABAJO.md#acceso-a-los-originales-académicos) y la matriz del plan. Cita cada criterio con su historia (HU-07/CA-03), vincula RF, RNF y casos de prueba y distingue las ampliaciones posteriores. Comprueba RF-16 en todas las historias. Mantén el aviso, reporte y cuotas técnicas de IA en el MVP. Reserva Premium, consumo comercial, suscripción y publicación en Google Play para la evolución posterior. Vincula las evidencias del ODS 4 con la meta 4.3 y el indicador 4.3.1.

## Diseño de cada funcionalidad

La base actual es la plantilla Flutter. Introduce la arquitectura acordada al desarrollar cada historia.

- Organiza por funcionalidad en `lib/features/<funcionalidad>/`. Usa `presentacion` para vistas Material 3, rutas nombradas y estado Riverpod, `dominio` para entidades, casos de uso y contratos de repositorio, y `datos` para implementaciones, conversiones y acceso local o remoto.
- Mantén el dominio independiente de Flutter, Firebase y SQLite. Inyecta repositorios mediante Riverpod. Evita consultas y reglas de negocio en widgets. Comparte solo código de uso común demostrado.
- Usa `lower_snake_case` para archivos, `UpperCamelCase` para tipos y `lowerCamelCase` para miembros. Respeta los lints de `analysis_options.yaml`. Justifica nuevas dependencias y limita el formato a los archivos afectados.
- Consulta el [índice de los 24 PNG](docs/diseno/mockups/indice.json) y su [README](docs/diseno/mockups/README.md). Implementa componentes Flutter funcionales, adaptables e interactivos. Evita usar capturas completas como interfaz. Prueba objetivos táctiles de 48 dp y etiquetas Semantics. Documenta las decisiones pendientes de diseño. Externaliza textos en español y quechua. Comprueba contraste, texto ampliado, orden de foco y etiquetas con TalkBack.
- Contempla carga, ausencia de resultados, errores recuperables, falta de conexión y reintentos. Conserva las entradas del usuario al fallar una operación.

## Datos y seguridad

- Usa Firebase Authentication para identidad, Firestore para registros y Storage para archivos autorizados. Aplica permisos por propietario y rol en reglas y funciones. Rechaza la autoasignación de administrador y prueba accesos cruzados.
- Restringe publicación y despublicación al administrador en el backend. Prueba la visibilidad del contenido por rol tras sincronizar.
- Aísla SQLite y archivos locales por cuenta. Guarda cada cambio offline y su operación pendiente en una transacción. Conserva identificadores únicos en los reintentos, versiona cambios y propaga eliminaciones. Documenta y prueba la política de conflictos antes de sincronizar.
- Canaliza el tutor textual por Cloud Functions. Advierte que las respuestas pueden contener errores y permite reportarlas desde la conversación. Protege los reportes y prueba su recepción. Valida identidad, entrada y cuota en el servidor. Registra consumo sin exponer consultas personales. Evita cobros de cuota duplicados ante reintentos. Mantén proveedor y límites configurables. Reserva pagos reales y suscripciones para después del MVP. Trata las cifras de consumo de los diseños como ilustrativas.
- Mantén claves de API, credenciales, secretos, almacenes de firma y contraseñas fuera de GitHub, incluso en ejemplos, capturas y registros. Revisa el diff y los archivos nuevos antes de compartir. Usa datos de prueba y conserva evidencias personales con acceso restringido.

## Cierre de una historia

1. Vincula criterios de aceptación del plan con pruebas reproducibles. Cubre éxito, errores y, cuando corresponda, permisos, desconexión y reconexión.
2. Ejecuta `dart format` sobre los Dart modificados, `flutter analyze` y `flutter test`. Cuando exista la suite, ejecuta `flutter test integration_test -d <id>` en el dispositivo elegido. Verifica en Android los flujos afectados.
3. Documenta rutas, configuración, cambios de persistencia y pasos de reproducción relevantes. Actualiza la bitácora con resultados, limitaciones y siguiente paso. Distingue comprobaciones propias de antecedentes reportados.
4. Conserva evidencias anonimizadas, consentimiento y uso de IA para el Anexo C. Comprueba los mínimos de cada hito en el plan y adjunta el Anexo B firmado en E4.
5. Incluye en el pull request la historia, cambios, pruebas y evidencias disponibles. Marca como pendiente todo criterio sin verificar. No atribuyas contribuciones ni inventes resultados.

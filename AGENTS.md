# Bilmex — reglas de trabajo, contenido y diseño

Fecha de revisión: 30 de noviembre de 2026.

## Alcance y aprobación obligatoria

- Este proyecto es una landing page de materiales para construcción hecha en Rails. Mantener la solución simple y reutilizar la estructura existente.
- **Antes de implementar cualquier cambio, presentar la propuesta y preguntar al usuario. Esperar su aprobación explícita antes de modificar código, estilos, contenido visible, imágenes, rutas, dependencias o configuración.**
- La solicitud inicial autoriza únicamente la revisión y la creación de este documento; no autoriza implementar las propuestas aquí descritas.
- Cada propuesta debe indicar qué cambiará, para qué, qué archivos afectará y qué información falta. Si cambia el alcance aprobado, consultar de nuevo.
- Se permite inspeccionar archivos y preparar propuestas sin modificar la aplicación.
- **No agregar tests**, infraestructura de pruebas ni dependencias para pruebas. Validar manualmente los cambios que se autoricen.
- No publicar ni desplegar sin autorización explícita. No hacer refactors ajenos al cambio aprobado.

## Atomicidad e idempotencia

- Escribir código atómico: cada método, servicio y cambio debe resolver una responsabilidad concreta y mantener un alcance pequeño y coherente.
- Cuando una operación modifique varios datos que deban persistirse juntos, usar una transacción adecuada: completar el conjunto o revertirlo sin dejar estados parciales.
- Hacer idempotentes las operaciones que puedan repetirse por reintentos, doble clic, callbacks, jobs, seeds o solicitudes duplicadas: repetir la misma operación lógica no debe crear registros, envíos ni otros efectos secundarios duplicados.
- Cuando sea necesario, usar identificadores de operación, restricciones únicas y controles de concurrencia apropiados. Deshabilitar un botón por sí solo no garantiza idempotencia del servidor.
- No asumir que una transacción de base de datos puede revertir un correo o una llamada externa. Definir cómo se detectan duplicados y cómo se recupera una operación cuando el resultado del proveedor es incierto, sin prometer una entrega exactamente una vez si no se puede garantizar.
- Aplicar estas medidas donde aporten una garantía necesaria y mantener la solución simple. No introducir infraestructura ni modificar flujos existentes fuera del alcance autorizado únicamente por esta regla.

## Prioridades indicadas por el cliente

1. Presentar los materiales desde el inicio y facilitar inmediatamente una cotización.
2. Incluir misión, visión, historia y valores en **Nosotros**. La instrucción más reciente pide una sección dentro del inicio, con «¿Por qué Bilmex?» debajo, en lugar de una página separada.
3. Conservar el contenido propio que ya existe en el proyecto, sujeto a confirmar su vigencia.
4. Tomar el sitio de referencia como orientación de fotografías y apariencia, sin sustituir automáticamente el contenido propio.

Referencia proporcionada: https://bilmex.com.mx.

La referencia pública se revisó finalmente en Google Chrome el 30 de noviembre de 2026, sin solicitar permisos adicionales. La consulta web y la terminal no lograron acceder, pero el navegador nativo sí. Se observaron una cabecera oscura, hero con fotografía de obra y velo oscuro, título centrado grande con acento naranja, acciones de cotización y catálogo, y tarjetas fotográficas con degradado y texto superpuesto. El catálogo tiene dos tarjetas destacadas y una cuadrícula para las demás categorías. Adaptar esta dirección visual a móvil y a ambos temas, conservando el logo propio.

El bloque publicado «¿Por qué BILMEX?» contiene: **Entrega en obra** («Llevamos los materiales directo a tu construcción. Sin complicaciones.»), **Disponibilidad inmediata** («Stock permanente de los materiales más demandados. Pedido hoy, entrega hoy.») y **Marcas líderes** («DeAcero, Gerdau, Cemex, Holcim, Tolteca y más. Solo calidad certificada.»). El usuario pidió conservar este bloque debajo de Nosotros; no ampliar estas afirmaciones con nuevas promesas.

## Base local revisada

- Inicio: `app/views/static_pages/index.html.erb`.
- Cabecera: `app/views/shared/_header.html.erb`.
- Layout: `app/views/layouts/application.html.erb`.
- Estilos: `app/assets/stylesheets/application.scss`.
- Rutas: `config/routes.rb`; actualmente no hay ruta para Nosotros.
- Hay imágenes locales de materiales y fotografías en `app/assets/images/backgrounds/` y `app/assets/images/banner/`, además de logos en `app/assets/images/logos/`.
- La vista mezcla materiales con contenido institucional y conserva secciones de plantilla con testimonios, nombres de equipo y FAQs genéricos en inglés. Comprobar su visibilidad antes de proponer su retiro.
- La cabecera conserva un teléfono de ejemplo y un correo anterior. El usuario confirmó **ventas@bilmex.com.mx** como correo de cotizaciones. El formulario actual no define un destino de envío ni campos con `name`; no presentarlo como una cotización funcional.

## Colores

La identidad propia es **azul y naranja**, como se observa en los PNG de Bilmex de `app/assets/images/logos/`. Conservar ambos colores aunque la referencia publicada use principalmente naranja y negro. Los valores HEX siguientes son los tokens existentes del proyecto para la interfaz; no son una extracción exacta de los PNG, que contienen textura y variaciones de color. No sustituir el azul de marca por negro ni copiar el logotipo tipográfico del sitio de referencia.

| Función | Color de referencia | Regla |
| --- | --- | --- |
| Marca principal | Azul `#004A9B` | Identidad, enlaces y elementos principales. |
| Acento | Naranja `#FF6000` | Destacar la acción de cotizar con moderación. |
| Títulos y superficies oscuras | `#1F2A2E` | Jerarquía y contraste. |
| Fondo principal | `#FFFFFF` | Mantener claridad y espacio visual. |
| Fondo alterno | `#F4F8FA` | Separar secciones sin añadir colores nuevos. |
| Texto secundario | `rgba(31, 42, 46, 0.7)` | Solo sobre fondos que permitan lectura clara. |

El SCSS inicial declara azul y naranja, pero el CSS incluido contiene `--bs-primary: #004b9b`, `--bs-secondary: #1f2a2e`, un RGB primario naranja y residuos verdes como `#C1FF72`. No tomar estos residuos como colores de marca. Proponer una unificación de variables y sus equivalentes RGB y obtener aprobación antes de corregirlos. Verificar contraste en texto, botones, estados hover y foco; no asumir que blanco sobre naranja resulta legible.

### Aplicación de colores por tema

| Elemento | Modo claro | Modo oscuro |
| --- | --- | --- |
| Fondo de página | Blanco `#FFFFFF` | Oscuro `#1F2A2E` |
| Superficies y tarjetas | Blanco y alternos `#F4F8FA` | Superficies oscuras diferenciadas mediante variables del tema |
| Texto principal | `#1F2A2E` | `#F4F8FA` |
| Identidad | Azul `#004A9B` y naranja `#FF6000` | Conservar azul y naranja; ajustar superficies para que sean legibles |
| Cotización y acentos | Naranja, con texto de contraste comprobado | Naranja, con texto de contraste comprobado |
| Enlaces y foco | Azul cuando tenga contraste suficiente | Usar una variante accesible para interfaz si es necesaria; no recolorear el logo |

Definir colores de texto secundario, bordes, hover y foco mediante variables por tema. No reutilizar el texto oscuro semitransparente sobre fondos oscuros. Mantener la fotografía del hero y su velo de contraste en ambos modos.

## Logos: archivos reales y uso obligatorio

Ruta correcta: `app/assets/images/logos/`. Usar los recursos locales mediante `image_tag` y el pipeline de Rails; no enlazarlos como rutas físicas `/app/assets/...`.

| Archivo | Contenido observado | Uso |
| --- | --- | --- |
| `bilmexbg.png` | Logo horizontal BILMEX con símbolo azul/naranja y transparencia; 747 × 333 px | Recurso preferente para cabecera y pie. Preservar sus colores y proporción. |
| `bilmex.png` | Logo horizontal BILMEX azul/naranja sobre fondo claro texturizado; 1130 × 504 px | Usar cuando se quiera conservar expresamente ese fondo; no tratarlo como transparente. |
| `logo-white.svg` | Logotipo «Studiova» blanco con punto verde de la plantilla | **No usar como logo de Bilmex**, tampoco en modo oscuro. |

- El logo de Bilmex debe aparecer en la cabecera y enlazar al inicio. Si se utiliza en el pie, usar el mismo recurso de marca.
- Mantener `height: auto`, proporción original, tamaño legible en móvil y espacio libre alrededor. No estirar, recortar el símbolo, separar el nombre ni reconstruirlo con texto.
- Texto alternativo: «Bilmex»; si el enlace solo contiene la imagen, su nombre accesible debe permitir identificar el regreso al inicio.
- El usuario indicó usar `app/assets/images/bilmexbg.png` como logo de cabecera y pie, sin fondo blanco en el contenedor. Esta indicación reemplaza la selección anterior de `logos/bilmexbg.png`. Conservar sus colores sin filtros `invert` o `brightness`.
- Los botones y enlaces de cotización utilizan un icono de sobre para indicar que la solicitud se prepara por email.
- No sustituir el logo por el de la referencia ni por recursos de plantilla. No crear una nueva variante, favicon o recoloración sin aprobación.

## Reglas visuales para futuras propuestas

- Conservar el logo Bilmex sin deformarlo, recolorearlo ni reemplazarlo sin aprobación.
- Mantener Manrope, ya declarada en el proyecto, y Bootstrap existente. No introducir otra librería visual sin consultar.
- Favorecer una apariencia comercial de materiales para construcción: fotografías claras, títulos breves, catálogo fácil de recorrer y llamadas a cotizar visibles.
- Mantener fondos claros en light mode y oscuros en dark mode, espacio entre bloques y jerarquía consistente. Adaptar el hero fotográfico de la referencia sin sacrificar la lectura ni el acceso inmediato a cotización.
- Usar tarjetas de material con proporciones coherentes, imágenes de altura uniforme y recortes que permitan reconocer el producto. Reutilizar la base local de tarjetas antes de proponer una estructura nueva.
- **Mobile first obligatorio:** escribir primero los estilos para pantallas pequeñas y ampliar mediante media queries `min-width`. Empezar con contenido en una columna, navegación móvil usable y controles táctiles de al menos 44 × 44 px. Evitar desplazamiento horizontal y que la cabecera fija tape títulos o enlaces de sección.
- Usar botones con texto explícito, como «Solicitar cotización». No depender de una flecha sin etiqueta para la acción principal.
- Mantener foco visible, etiquetas de campos, textos alternativos útiles y navegación por teclado. No ocultar contenido esencial detrás de animaciones.
- Fotografías: priorizar material propio y representativo. Usar la referencia para encuadre y estilo; confirmar permiso antes de reutilizar sus archivos. No asumir que las imágenes genéricas de la plantilla pertenecen al cliente.

## Estructura autorizada

Última estructura solicitada: tres secciones principales (hero, Nosotros y materiales), más formulario de contacto para cotizar y pie. «¿Por qué Bilmex?» va dentro de Nosotros, debajo de la información institucional. No recuperar testimonios, equipo ni FAQs de plantilla.

| Área | Contenido y objetivo |
| --- | --- |
| Cabecera | Logo, Inicio, Materiales, Nosotros y acción visible de cotizar. |
| Inicio | Mensaje breve sobre la oferta y acceso inmediato a cotización. |
| Materiales | Categorías y descripciones existentes, con fotografías correspondientes. |
| Cotización / contacto | Canal real confirmado y pasos claros para solicitar material. |
| Nosotros | Misión, visión, historia y valores existentes; debajo, el bloque «¿Por qué Bilmex?» de la referencia. |
| Pie | Datos reales de contacto y enlaces útiles confirmados. |

El usuario autorizó implementar esta estructura y los temas claro/oscuro. Nosotros utiliza pestañas accesibles para Misión, Visión, Valores e Historia; mostrar solo un panel a la vez y conservar íntegro el contenido proporcionado. Mantener la navegación por teclado y los atributos ARIA. Para cambios posteriores fuera de este alcance, presentar propuesta y pedir aprobación.

La cotización utiliza un POST a `/cotizaciones`, validación en Rails y QuotationMailer mediante SMTP de Zoho (sin SDK de Mailjet ni yajl-ruby). Destinatario habitual: `ventas@bilmex.com.mx`; durante las pruebas el usuario autorizó `aldomaragui@gmail.com`, configurado en `.env` mediante `QUOTATIONS_TO_EMAIL`. El remitente se obtiene de `SMTP_USERNAME` (ventas@bilmex.com.mx), salvo `SMTP_FROM_EMAIL` explícito para un alias autorizado. Usar `SMTP_ADDRESS`, `SMTP_PORT` y `SMTP_PASSWORD` (contraseña de aplicación Zoho). Las variables MAILJET_* ya no se utilizan. Mostrar éxito solo si el proveedor acepta el envío; conservar los campos al fallar. No enviar correos reales de prueba sin autorización.

## Light mode, dark mode y selector de tema

- Implementar estilos completos para **claro y oscuro**: página, cabecera, navegación, tarjetas, formulario, pie, bordes, textos, enlaces y estados interactivos.
- Usar por defecto la preferencia del dispositivo mediante `prefers-color-scheme`. Mientras no haya selección manual, seguir los cambios del sistema.
- Incluir un botón accesible y visible para alternar claro/oscuro, con nombre que explique la acción y estado identificable; no depender solo de un icono o del color.
- Conservar la elección manual entre visitas mediante almacenamiento local. Si no está disponible, el cambio debe seguir funcionando durante la visita.
- No mostrar el botón «Usar tema del dispositivo»: el usuario pidió retirarlo. Mantener únicamente el botón de alternancia con icono; la preferencia del sistema es el valor inicial cuando no existe una elección manual guardada.
- Aplicar el tema inicial antes de mostrar la página para evitar destellos del tema incorrecto y mantener el comportamiento al navegar con Turbo.
- Centralizar los colores de cada tema con variables CSS y declarar `color-scheme` para los controles nativos. Mantener los acentos de marca y verificar contraste en ambos temas.
- No invertir los colores de las fotografías ni modificar el logo mediante filtros para crear el modo oscuro.

## Reglas de contenido

- Redactar en español claro, orientado a quien compra materiales.
- Conservar las especificaciones propias existentes; no inventar precios, stock, marcas, cobertura, entregas, certificaciones, testimonios ni cifras comerciales.
- Correo confirmado por el usuario para cotizaciones: **ventas@bilmex.com.mx**. No sustituirlo por direcciones deducidas de los dominios.
- Confirmar teléfono, WhatsApp, dirección y horario antes de publicarlos.
- El formulario debe dirigir las cotizaciones al correo confirmado. El correo destinatario por sí solo no configura SMTP ni autoriza a inventar credenciales. Distinguir entre abrir el cliente de correo con `mailto:` y realizar un envío desde Rails; informar cualquier configuración pendiente y nunca simular un envío exitoso.
- Detectar textos y enlaces de plantilla, datos de ejemplo y botones sin destino. Proponer retirarlos o reemplazarlos; no hacerlo automáticamente.
- Si falta información, registrarla como pendiente en la propuesta; no rellenar con afirmaciones comerciales supuestas.

## Validación manual después de cambios autorizados

- Revisar primero móvil y después escritorio: menú, cabecera fija, imágenes, objetivos táctiles y legibilidad.
- Verificar ambos temas, preferencia inicial del dispositivo, alternancia manual, persistencia y navegación con Turbo.
- Comprobar que cada botón de cotización llega al canal aprobado y que los enlaces apuntan a destinos reales.
- Revisar que Nosotros contiene el contenido institucional aprobado y que el inicio prioriza materiales y cotización.
- Comprobar ausencia de datos de ejemplo en lo que se vaya a publicar y revisar errores visibles de navegación y consola.
- No enviar cotizaciones de prueba a terceros sin autorización.
- Informar qué se verificó y qué quedó pendiente. No agregar tests automatizados.

## Marcas en el catálogo

- El texto naranja de las tarjetas representa marcas y no es un enlace ni un botón de cotización.
- Mostrarlo solo en Acero: DeAcero · Gerdau · SanLuis; Concreto premezclado: Cemex · Holcim; Cementos y morteros: Holcim · Tolteca.
- Las otras siete categorías no llevan ese texto naranja ni enlaces «Cotizar material». Las acciones de cotización se mantienen en cabecera, hero y formulario.

## Favicon, SEO y color del navegador

- Usar `app/assets/images/favicon.png` como favicon PNG, icono Apple y logo compacto de la cabecera en móvil (menos de 576 px). En pantallas mayores usar `bilmexbg.png`. No generar variantes ni cambiar sus colores.
- El selector claro/oscuro muestra solo el icono en todos los tamaños; mantener etiqueta accesible dinámica.
- `theme-color`: azul `#004A9B` en oscuro y naranja `#FF6000` en claro, sincronizado con la preferencia del dispositivo y la selección manual desde la carga inicial.
- Conservar título y descripción SEO en español, URL canónica de producción `https://bilmex.com.mx/`, metadatos Open Graph y datos estructurados Organization con información real. No inventar dirección, teléfono, puntuaciones ni cobertura. No prometer posiciones en buscadores.

- Las descripciones debajo de los títulos de las diez tarjetas deben conservar los textos del catálogo de https://bilmex.com.mx, verificados en el navegador. No abreviarlos ni reemplazarlos por redacción genérica sin indicación del usuario.

- El formulario de cotización usa un checklist accesible de las diez categorías para seleccionar varias a la vez. Incluir todas las seleccionadas en el correo enviado desde Rails; no reemplazarlo por un selector de una sola opción.

## Actualización autorizada — contactos y antispam (4 de diciembre de 2026)

- Orden vigente: hero → catálogo → ¿Por qué Bilmex? → Nosotros (título y pestañas) → cotizador. Esta instrucción sustituye el orden anterior.
- Guardar en PostgreSQL las solicitudes válidas antes de notificar por SMTP; nunca descartar el contacto porque falle el correo.
- Protección antispam local: token firmado vinculado a sesión con caducidad de dos horas, mínimo tres segundos de llenado, campo trampa y límite de cinco solicitudes cada tres minutos por IP. No garantiza eliminar todo el spam. El límite de Rails usa el cache store configurado; con memoria local es por proceso.
- Idempotencia: clave única por formulario y huella del contenido. Reintentos del mismo formulario no crean contactos ni intentos SMTP duplicados. Un cambio de contenido con la misma clave produce conflicto. No reintentar automáticamente envíos fallidos o de resultado incierto.
- /contacts es privado, con login y logout, sesión de una hora y contraseña almacenada como hash con sal en CONTACTS_ADMIN_PASSWORD_DIGEST. No versionar la contraseña ni su hash de producción. Limitar intentos de login.
- Listado de 25 contactos por página, más recientes primero, tabla adaptable a móvil y estados precisos de SMTP. Excluir el área privada de indexación, caché y analítica.
- No enviar correos reales durante verificaciones ni agregar tests.

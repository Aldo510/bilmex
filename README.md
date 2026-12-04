# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...

## Cotizaciones con Zoho SMTP

Instalar dependencias con `bundle install` y reiniciar completamente `bin/dev` después de cambiar `.env`. El formulario envía por POST a `/cotizaciones` y utiliza Action Mailer con SMTP de Zoho. No utiliza Mailjet, ni requiere migraciones o workers.

Variables de entorno (en desarrollo se cargan con dotenv-rails; en producción configurarlas en el hosting):

- `SMTP_ADDRESS`: servidor SMTP indicado por Zoho para la cuenta y región; por defecto `smtp.zoho.com`.
- `SMTP_PORT`: `587` para STARTTLS obligatorio o `465` para SSL directo.
- `SMTP_USERNAME`: correo completo de la cuenta, `ventas@bilmex.com.mx`.
- `SMTP_PASSWORD`: contraseña de aplicación generada en esa cuenta de Zoho. No usar claves de Mailjet ni compartir la contraseña.
- `SMTP_FROM_EMAIL`: opcional; si no se define se usa `SMTP_USERNAME`. Debe ser la cuenta autenticada o un alias autorizado.
- `QUOTATIONS_TO_EMAIL`: destinatario; por defecto `ventas@bilmex.com.mx`. Durante las pruebas locales se usa `aldomaragui@gmail.com`. Al terminar, quitar esa variable o cambiarla a ventas.

Las variables antiguas `MAILJET_*` ya no se utilizan. Nunca incluir `.env` en git.

El correo del visitante se utiliza como Reply-To. Si el servidor rechaza el envío, el formulario muestra un error y conserva los campos. La aceptación SMTP no garantiza la llegada a la bandeja principal. No reintentar automáticamente un envío de resultado incierto.

No enviar correos de prueba sin autorización.

## Contactos privados y protección antispam

Ejecutar `bin/rails db:migrate` en la base de datos de cada ambiente. Las solicitudes válidas se guardan en `contacts` antes de notificar por SMTP. El listado está en `/contacts` y redirige a `/contacts/login` hasta ingresar la contraseña. Incluye cierre de sesión, caducidad de una hora, paginación y estados SMTP. El área privada no incluye analítica ni permite caché o indexación.

El acceso requiere `CONTACTS_ADMIN_PASSWORD_DIGEST` en las variables del servidor. En desarrollo ya se configuró en `.env` el hash de la contraseña indicada por el usuario. Para crear un hash nuevo, ejecutar en consola Ruby (introducir la contraseña sin escribirla como argumento del comando):

```ruby
require "io/console"
require "securerandom"
require "openssl"
password = IO.console.getpass("Contraseña: ")
salt = SecureRandom.hex(16)
digest = OpenSSL::KDF.pbkdf2_hmac(password, salt: salt, iterations: 210_000, length: 32, hash: "SHA256").unpack1("H*")
puts "#{salt}:#{digest}"
```

Guardar el resultado como `CONTACTS_ADMIN_PASSWORD_DIGEST` fuera del repositorio y reiniciar Rails. Cambiarlo invalida las sesiones existentes.

Cada formulario público tiene un token firmado ligado a sesión (caduca en dos horas), un tiempo mínimo de tres segundos, un campo trampa y el límite existente de solicitudes por IP. Rails utiliza el cache store configurado; con memoria local el límite es por proceso, no global entre servidores.

Un índice único y un cambio de estado atómico evitan contactos o intentos de envío duplicados por reintentos del mismo formulario. Los errores conocidos quedan como fallo y los timeouts/desconexiones como resultado incierto. No se reintentan automáticamente. Un cierre inesperado durante SMTP puede dejar el estado sin confirmar: revisar el proveedor antes de cualquier reenvío manual. «Aceptado por SMTP» no garantiza entrega final (por ejemplo, un rebote posterior por DMARC).

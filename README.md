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

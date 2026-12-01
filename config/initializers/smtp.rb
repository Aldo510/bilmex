# Zoho SMTP. Credentials are loaded from .env locally and environment variables in production.
Rails.application.config.x.quotations.recipient = ENV.fetch("QUOTATIONS_TO_EMAIL", "ventas@bilmex.com.mx")

if Rails.env.development? || Rails.env.production?
  smtp_port = Integer(ENV.fetch("SMTP_PORT", "587"))
  Rails.application.config.action_mailer.delivery_method = :smtp
  Rails.application.config.action_mailer.raise_delivery_errors = true
  Rails.application.config.action_mailer.perform_deliveries = true
  Rails.application.config.action_mailer.smtp_settings = {
    address: ENV.fetch("SMTP_ADDRESS", "smtp.zoho.com"),
    port: smtp_port,
    user_name: ENV["SMTP_USERNAME"],
    password: ENV["SMTP_PASSWORD"],
    authentication: :login,
    enable_starttls_auto: false,
    enable_starttls: smtp_port != 465,
    ssl: smtp_port == 465,
    openssl_verify_mode: "peer",
    open_timeout: 10,
    read_timeout: 20
  }
end

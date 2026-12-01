class QuotationMailer < ApplicationMailer
  def request_quote
    @quotation = params.fetch(:quotation)
    mail(
      from: email_address_with_name(ENV.fetch("SMTP_FROM_EMAIL") { ENV.fetch("SMTP_USERNAME") }, "Bilmex"),
      to: Rails.configuration.x.quotations.recipient,
      reply_to: @quotation.correo,
      subject: "Nueva solicitud de cotización — Bilmex"
    )
  end
end

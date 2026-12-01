class QuotationsController < ApplicationController
  rate_limit to: 5, within: 3.minutes, only: :create, with: -> {
    respond_to do |format|
      format.json { render json: { error: "Has enviado varias solicitudes. Inténtalo de nuevo en unos minutos." }, status: :too_many_requests }
      format.html { redirect_to root_path(anchor: "cotizar"), alert: "Espera unos minutos antes de enviar otra solicitud." }
    end
  }

  def create
    quotation = QuotationRequest.new(params.except(:authenticity_token).permit(:nombre, :correo, :telefono, :mensaje, materiales: []).to_h)
    unless quotation.valid?
      return respond_with_error(quotation.errors.map(&:message).uniq.join(" "), :unprocessable_entity)
    end

    begin
      if ENV["SMTP_USERNAME"].blank? || ENV["SMTP_PASSWORD"].blank?
        raise "SMTP credentials are not configured"
      end
      QuotationMailer.with(quotation: quotation).request_quote.deliver_now
    rescue StandardError => error
      # Avoid logging the message, which may contain credentials or customer data.
      Rails.logger.error("Quotation delivery failed (#{error.class.name})")
      return respond_with_error("No pudimos enviar tu solicitud. Inténtalo de nuevo o escríbenos a ventas@bilmex.com.mx.", :service_unavailable)
    end

    respond_to do |format|
      format.json { render json: { message: "Tu solicitud fue enviada a nuestro equipo de ventas. Gracias por contactar a Bilmex." } }
      format.html { redirect_to root_path(anchor: "cotizar"), notice: "Tu solicitud fue enviada a nuestro equipo de ventas." }
    end
  end

  private

  def respond_with_error(message, status)
    respond_to do |format|
      format.json { render json: { error: message }, status: status }
      format.html { redirect_to root_path(anchor: "cotizar"), alert: message }
    end
  end
end

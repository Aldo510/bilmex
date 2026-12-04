class QuotationsController < ApplicationController
  rate_limit to: 5, within: 3.minutes, only: :create, with: -> {
    respond_with_error("Has enviado varias solicitudes. Inténtalo de nuevo en unos minutos.", :too_many_requests)
  }

  def create
    payload = ContactFormToken.read(params[:form_token], session)
    return respond_with_error("El formulario caducó. Recarga la página e inténtalo de nuevo.", :unprocessable_entity) unless payload
    return respond_with_success if params[:website].present?

    # Repeated requests with a persisted key remain safe even after a quick retry.
    if ContactFormToken.too_fast?(payload) && !Contact.exists?(submission_key: payload.fetch("key"))
      return respond_with_error("Espera unos segundos antes de enviar tu solicitud.", :unprocessable_entity)
    end

    quotation = QuotationRequest.new(params.except(:authenticity_token, :form_token, :website).permit(:nombre, :correo, :telefono, :mensaje, materiales: []).to_h)
    unless quotation.valid?
      return respond_with_error(quotation.errors.map(&:message).uniq.join(" "), :unprocessable_entity)
    end

    ContactSubmission.call(quotation: quotation, submission_key: payload.fetch("key"))
    respond_with_success
  rescue ContactSubmission::PayloadConflict
    respond_with_error("Este formulario ya fue enviado. Recarga la página para crear otra solicitud.", :conflict)
  rescue ActiveRecord::ActiveRecordError => error
    Rails.logger.error("Contact persistence failed (#{error.class.name})")
    respond_with_error("No pudimos confirmar tu solicitud. Inténtalo de nuevo sin recargar el formulario.", :service_unavailable)
  end

  private

  def respond_with_success
    message = "Recibimos tu solicitud de cotización. Gracias por contactar a Bilmex."
    respond_to do |format|
      format.json { render json: { message: message, form_token: ContactFormToken.issue(session) } }
      format.html { redirect_to root_path(anchor: "cotizar"), notice: message }
    end
  end

  def respond_with_error(message, status)
    respond_to do |format|
      format.json { render json: { error: message }, status: status }
      format.html { redirect_to root_path(anchor: "cotizar"), alert: message }
    end
  end
end

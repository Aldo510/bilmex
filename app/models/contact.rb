class Contact < ApplicationRecord
  validates :submission_key, :request_digest, presence: true
  validates :delivery_status, inclusion: { in: %w[pending sending sent failed uncertain] }
  validate :valid_quotation

  def self.quotation_attributes(quotation)
    {
      nombre: quotation.nombre, correo: quotation.correo,
      telefono: quotation.telefono, mensaje: quotation.mensaje,
      materiales: Array(quotation.materiales)
    }
  end

  private

  def valid_quotation
    quotation = QuotationRequest.new(attributes.slice("nombre", "correo", "telefono", "mensaje", "materiales"))
    return if quotation.valid?

    quotation.errors.each { |error| errors.add(error.attribute, error.message) }
  end
end

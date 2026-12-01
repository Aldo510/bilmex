class QuotationRequest
  include ActiveModel::Model

  MATERIALS = [
    "Acero", "Concreto premezclado", "Cementos y morteros", "Agregados",
    "Ferretería y herramienta", "Equipo de seguridad", "Pinturas y complementos",
    "Prefabricados", "Block", "Madera"
  ].freeze

  attr_accessor :nombre, :correo, :telefono, :mensaje
  attr_reader :materiales

  validates :nombre, presence: { message: "Escribe tu nombre." }, length: { maximum: 120, message: "El nombre es demasiado largo." }
  validates :correo, presence: { message: "Escribe tu correo." },
    format: { with: URI::MailTo::EMAIL_REGEXP, message: "Escribe un correo válido." },
    length: { maximum: 200, message: "El correo es demasiado largo." }
  validates :telefono, length: { maximum: 30, message: "El teléfono es demasiado largo." }
  validates :mensaje, presence: { message: "Indica qué necesitas cotizar." }, length: { maximum: 3000, message: "El mensaje debe tener hasta 3000 caracteres." }
  validate :allowed_materials
  validate :single_line_contact

  def materiales=(values)
    @materiales = Array(values).map(&:to_s).reject(&:blank?).uniq
  end

  private

  def allowed_materials
    errors.add(:materiales, "Selecciona materiales del catálogo.") if (Array(materiales) - MATERIALS).any?
  end

  def single_line_contact
    if [ nombre, correo, telefono ].any? { |value| value.to_s.match?(/[\r\n]/) }
      errors.add(:base, "Los datos de contacto deben escribirse en una sola línea.")
    end
  end
end

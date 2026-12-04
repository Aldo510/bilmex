class ContactFormToken
  MINIMUM_FILL_TIME = 3.seconds

  def self.issue(session)
    session[:contact_form_session_id] ||= SecureRandom.hex(32)
    verifier.generate(
      { "key" => SecureRandom.uuid, "session_id" => session[:contact_form_session_id], "issued_at" => Time.current.to_i },
      purpose: "quotation", expires_in: 2.hours
    )
  end

  def self.read(token, session)
    return unless token.is_a?(String) && token.bytesize <= 8192

    payload = verifier.verified(token, purpose: "quotation")
    return unless payload.is_a?(Hash) && session[:contact_form_session_id].present?
    return unless payload["key"].to_s.match?(/\A[0-9a-f-]{36}\z/)
    return unless payload["session_id"] == session[:contact_form_session_id]
    return unless payload["issued_at"].is_a?(Integer)

    payload
  end

  def self.too_fast?(payload)
    Time.current.to_i - payload.fetch("issued_at") < MINIMUM_FILL_TIME
  end

  def self.verifier
    Rails.application.message_verifier("contact-form")
  end
  private_class_method :verifier
end

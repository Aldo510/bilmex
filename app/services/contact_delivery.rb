require "net/smtp"

class ContactDelivery
  def self.call(contact)
    claimed = Contact.where(id: contact.id, delivery_status: "pending").update_all(
      delivery_status: "sending", delivery_attempted_at: Time.current, updated_at: Time.current
    )
    return unless claimed == 1

    begin
      raise ArgumentError, "SMTP is not configured" if ENV["SMTP_USERNAME"].blank? || ENV["SMTP_PASSWORD"].blank?
      QuotationMailer.with(quotation: contact).request_quote.deliver_now
    rescue StandardError => error
      # Timeouts and disconnects may occur after SMTP accepted the message.
      known_rejection = error.is_a?(Net::SMTPAuthenticationError) || error.is_a?(Net::SMTPFatalError) || error.is_a?(Net::SMTPServerBusy) || error.is_a?(ArgumentError)
      Contact.where(id: contact.id).update_all(
        delivery_status: known_rejection ? "failed" : "uncertain",
        delivery_error: error.class.name, updated_at: Time.current
      )
      Rails.logger.error("Contact #{contact.id}: SMTP attempt failed (#{error.class.name})")
      return
    end

    # If this write fails after SMTP accepted the message, leave 'sending' untouched.
    # A repeated submission must never initiate another attempt in that situation.
    Contact.where(id: contact.id).update_all(delivery_status: "sent", smtp_accepted_at: Time.current, updated_at: Time.current)
  end
end

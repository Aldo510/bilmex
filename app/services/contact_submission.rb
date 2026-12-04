require "digest"

class ContactSubmission
  class PayloadConflict < StandardError; end

  def self.call(quotation:, submission_key:)
    attributes = Contact.quotation_attributes(quotation)
    digest = Digest::SHA256.hexdigest(attributes.merge(materiales: attributes[:materiales].sort).to_json)
    contact = Contact.create_or_find_by!(submission_key: submission_key) do |record|
      record.assign_attributes(attributes.merge(request_digest: digest))
    end
    raise PayloadConflict unless contact.request_digest == digest

    # An atomic database claim prevents simultaneous requests from sending twice.
    # Existing failed or uncertain attempts are deliberately not retried automatically.
    ContactDelivery.call(contact)
    contact.reload
  end
end

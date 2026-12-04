require "openssl"
require "digest"

class ContactsAccess
  ITERATIONS = 210_000
  SESSION_DURATION = 1.hour

  def self.authenticate(password)
    salt, expected = ENV.fetch("CONTACTS_ADMIN_PASSWORD_DIGEST", "").split(":", 2)
    return false if salt.blank? || expected.blank? || password.to_s.bytesize > 1024

    actual = OpenSSL::KDF.pbkdf2_hmac(password.to_s, salt: salt, iterations: ITERATIONS, length: 32, hash: "SHA256").unpack1("H*")
    ActiveSupport::SecurityUtils.secure_compare(actual, expected)
  end

  def self.fingerprint
    Digest::SHA256.hexdigest(ENV.fetch("CONTACTS_ADMIN_PASSWORD_DIGEST", ""))
  end
end

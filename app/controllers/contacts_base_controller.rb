class ContactsBaseController < ApplicationController
  layout "contacts"
  before_action :private_page_headers
  helper_method :contacts_authenticated?

  private

  def private_page_headers
    response.headers["Cache-Control"] = "no-store, private"
    response.headers["X-Robots-Tag"] = "noindex, nofollow"
  end

  def contacts_authenticated?
    access = session[:contacts_access]
    return false unless access.is_a?(Hash) && ENV["CONTACTS_ADMIN_PASSWORD_DIGEST"].present?

    authenticated_at = access["authenticated_at"].to_i
    authenticated_at <= Time.current.to_i && authenticated_at > ContactsAccess::SESSION_DURATION.ago.to_i &&
      ActiveSupport::SecurityUtils.secure_compare(access["credential"].to_s, ContactsAccess.fingerprint)
  end

  def require_contacts_access
    redirect_to contacts_login_path unless contacts_authenticated?
  end
end

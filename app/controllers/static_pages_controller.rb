class StaticPagesController < ApplicationController
  def index
    response.headers["Cache-Control"] = "no-store, private"
    @contact_form_token = ContactFormToken.issue(session)
  end
end

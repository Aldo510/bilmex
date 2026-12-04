class ContactsController < ContactsBaseController
  before_action :require_contacts_access

  def index
    @total = Contact.count
    @last_page = [(@total / 25.0).ceil, 1].max
    @page = params[:page].to_i.clamp(1, @last_page)
    @contacts = Contact.order(created_at: :desc, id: :desc).offset((@page - 1) * 25).limit(25)
  end
end

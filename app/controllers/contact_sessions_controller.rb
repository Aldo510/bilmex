class ContactSessionsController < ContactsBaseController
  rate_limit to: 10, within: 15.minutes, only: :create, with: -> {
    @error = "Demasiados intentos. Inténtalo de nuevo en unos minutos."
    render :new, status: :too_many_requests
  }

  def new
    redirect_to contacts_path if contacts_authenticated?
  end

  def create
    unless ContactsAccess.authenticate(params[:password])
      @error = "No se pudo iniciar sesión. Revisa la contraseña."
      return render :new, status: :unprocessable_entity
    end

    reset_session
    session[:contacts_access] = { "authenticated_at" => Time.current.to_i, "credential" => ContactsAccess.fingerprint }
    redirect_to contacts_path, status: :see_other
  end

  def destroy
    reset_session
    redirect_to contacts_login_path, status: :see_other
  end
end

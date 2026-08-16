class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception

  # Este método le dice a Devise a dónde ir después de cerrar sesión
  def after_sign_out_path_for(resource_or_scope)
    new_user_session_path
  end
end
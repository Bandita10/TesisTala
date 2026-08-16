# app/controllers/users/sessions_controller.rb
class Users::SessionsController < Devise::SessionsController
  protected

  def after_sign_out_path_for(resource_or_scope)
    new_user_session_path # Esto redirige a /users/sign_in
  end
end
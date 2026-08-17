# app/controllers/application_controller.rb
class ApplicationController < ActionController::Base
  before_action :authenticate_user!
  before_action :check_user_status

  private

  def check_user_status
    if user_signed_in? && current_user.disabled?
      sign_out current_user
      redirect_to new_user_session_path, alert: "Tu cuenta ha sido deshabilitada. Contacta al administrador."
    end
  end
end
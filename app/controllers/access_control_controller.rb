# app/controllers/access_control_controller.rb
class AccessControlController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin!

  def index
    @users = User.all
  end

  def update_role
    @user = User.find(params[:id])
    
    if @user.update(role: params[:role])
      redirect_to access_control_path, notice: "Rol actualizado correctamente para #{@user.email}."
    else
      redirect_to access_control_path, alert: "No se pudo actualizar el rol."
    end
  end

  private

  def require_admin!
    unless current_user&.admin?
      redirect_to root_path, alert: "Acceso denegado: Solo los administradores pueden gestionar accesos."
    end
  end
end
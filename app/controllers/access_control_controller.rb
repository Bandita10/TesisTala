class AccessControlController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin!

  def index
    @users = User.all.order(created_at: :desc)
    @new_user = User.new
  end

  def create_user
    @new_user = User.new(user_params)

    if @new_user.save
      redirect_to access_control_path, notice: "Usuario #{@new_user.email} registrado exitosamente con rol #{@new_user.role.capitalize}."
    else
      @users = User.all.order(created_at: :desc)
      flash.now[:alert] = "Error al registrar usuario: #{@new_user.errors.full_messages.to_sentence}"
      render :index, status: :unprocessable_entity
    end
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

  def user_params
    params.require(:user).permit(:email, :password, :password_confirmation, :role)
  end

  def require_admin!
    unless current_user&.admin?
      redirect_to root_path, alert: "Acceso denegado: Solo los administradores pueden gestionar accesos."
    end
  end
end
class SessionsController < ApplicationController
  def create
    if params[:email] == "admin@tala.com" && params[:password] == "password123"
      session[:user_id] = 1
      flash[:notice] = "¡Sesión iniciada con éxito!"
    else
      flash[:alert] = "Correo electrónico o contraseña incorrectos."
    end
    redirect_to root_path
  end

  def destroy
    session[:user_id] = nil
    flash[:notice] = "Sesión cerrada correctamente."
    redirect_to root_path
  end
end
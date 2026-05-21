class HomeController < ApplicationController
  # Filtro perimetral correcto de Devise para validar la sesión del usuario
  before_action :authenticate_user!

  def index
    # Aquí se procesará el contenido del Dashboard operativo
  end
end
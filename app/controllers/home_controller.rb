class HomeController < ApplicationController
  # Esta línea obliga al usuario a loguearse
  before_action :authenticate_user! 

  def index
    # Aquí irá el dashboard una vez que el usuario entre
  end
end
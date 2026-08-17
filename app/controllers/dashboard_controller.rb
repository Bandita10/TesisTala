class DashboardController < ApplicationController
  before_action :authenticate_user!

  def index
    @clients = Client.all

    client_id = params[:client_id_ext].to_s.strip
    loan_id   = params[:loan_id_ext].to_s.strip

    # Búsqueda por ID de Cliente si se ingresó
    if client_id.present?
      @clients = @clients.where("unique_id ILIKE ?", "%#{client_id}%")
    end

    # Búsqueda por ID de Préstamo si se ingresó
    if loan_id.present?
      @clients = @clients.where("loan_id ILIKE ?", "%#{loan_id}%")
    end
  end
end
class LoansController < ApplicationController
  before_action :authenticate_user! # Si usas Devise

  def index
    if params[:client_id_ext].present?
      # Limpiamos espacios en blanco y convertimos a mayúsculas
      query = params[:client_id_ext].to_s.strip.upcase
      
      # Busca por unique_id (CLI-001) o por el ID interno
      @clients = Client.where("UPPER(unique_id) = ? OR UPPER(loan_id) = ?", query, query)
    else
      # Si no se ingresó búsqueda, muestra todos o los primeros 10
      @clients = Client.all.order(created_at: :desc)
    end
  end
end
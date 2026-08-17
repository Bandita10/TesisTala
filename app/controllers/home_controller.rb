class DocumentosController < ApplicationController
  before_action :authenticate_user!

  def index
    @clients = Client.all

    # 1. Limpiamos espacios en blanco accidentales
    client_query = params[:client_id_ext].to_s.strip
    loan_query   = params[:loan_id_ext].to_s.strip

    # 2. Filtro por ID de Cliente (Insensible a mayúsculas/minúsculas)
    if client_query.present?
      @clients = @clients.where("unique_id ILIKE ?", "%#{client_query}%")
    end

    # 3. Filtro por ID de Préstamo (Insensible a mayúsculas/minúsculas)
    if loan_query.present?
      @clients = @clients.where("loan_id ILIKE ?", "%#{loan_query}%")
    end
  end
end
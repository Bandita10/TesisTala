Rails.application.routes.draw do
  # 1. Rutas de autenticación para los usuarios (Gema Devise)
  devise_for :users

  # 2. Ruta raíz del sistema (Página principal del Dashboard)
  root "home#index"
end
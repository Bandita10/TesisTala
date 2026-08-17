Rails.application.routes.draw do
  devise_for :users

  root "dashboard#index"

  # Rutas principales
  resources :loans, only: [:index]
  resources :settings, only: [:index]

  # Control de Accesos, actualización de roles y creación de usuarios
  get "accesos", to: "access_control#index", as: :access_control
  patch "access_control/:id/update_role", to: "access_control#update_role", as: :update_role_access_control
  post "access_control/create_user", to: "access_control#create_user", as: :create_user_access_control

  get "documentos", to: "dashboard#index", as: :documentos
end
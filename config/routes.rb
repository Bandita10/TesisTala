Rails.application.routes.draw do
  devise_for :users

  root "dashboard#index"

  # Rutas principales del Sidebar
  resources :loans, only: [:index]
  resources :settings, only: [:index]

  # Control de Accesos y actualización de roles
  get "accesos", to: "access_control#index", as: :access_control
  patch "access_control/:id/update_role", to: "access_control#update_role", as: :update_role_access_control

  # Buscador de documentos (apuntando al dashboard o al controlador de documentos correspondiente)
  get "documentos", to: "dashboard#index", as: :documentos
end
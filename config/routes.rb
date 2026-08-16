Rails.application.routes.draw do
  get "loans/index"
  get "settings/index"
  get "access_control/index"
  devise_for :users

  # Esta es la ruta para tu Dashboard
  get 'dashboard/index'

  # Módulo de Préstamos operativo con soporte de búsqueda (URL en español sin duplicados)
  resources :loans, path: 'prestamos', only: [:index]

  # Si quieres que el Dashboard sea la raíz cuando el usuario esté logueado:
  root "dashboard#index"

  get '/documentos', to: 'dashboard#index', as: 'documentos'

  # Se agregan los endpoints para los módulos de control de accesos y configuración.
  get '/accesos', to: 'access_control#index', as: 'access_control'
  get '/configuracion', to: 'settings#index', as: 'settings'
end
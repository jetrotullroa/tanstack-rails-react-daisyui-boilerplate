Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Devise routes (outside namespace to avoid parameter wrapping issues)
  devise_for :users,
    path: 'api/v1',
    path_names: {
      sign_in: 'login',
      sign_out: 'logout',
      registration: 'signup'
    },
    controllers: {
      sessions: 'api/v1/sessions',
      registrations: 'api/v1/registrations'
    }

  # API routes
  namespace :api do
    namespace :v1 do
      get 'welcome', to: 'welcome#index'
      get 'current_user', to: 'current_user#index'
      put 'users', to: 'users#update'
      
      # Password reset (MVP - no email verification)
      post 'check_email', to: 'password_resets#check_email'
      post 'reset_password', to: 'password_resets#reset_password'
    end
  end

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "home#index"
  
  # Catch-all route for client-side routing (must be last)
  get '*path', to: 'home#index', constraints: ->(req) { !req.path.start_with?('/api') }
end

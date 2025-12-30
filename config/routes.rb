Rails.application.routes.draw do
  root "dashboard#index"
  
  get "dashboard", to: "dashboard#index"
  # Dodalem as: :ping_device, zeby miec helper ping_device_path
  post "dashboard/ping/:id", to: "dashboard#ping_device", as: :ping_device
  
  resources :devices do
    resources :metrics, only: [:new, :create, :destroy] do
      resources :metric_values, only: [:new, :create]
    end
  end
  
  resources :metrics, only: [] do
    resources :alerts, only: [:new, :create]
  end
  
  resources :alerts, only: [:index, :destroy] do
    member do
      patch :resolve
    end
  end
  
  resources :groups
  resources :categories
  
  get "network_map", to: "network_map#index"
  get "analytics", to: "analytics#index"

  get "up" => "rails/health#show", as: :rails_health_check
end

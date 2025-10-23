Rails.application.routes.draw do
  # Admin authentication
  devise_for :admin_users, path: "admin", controllers: {
    sessions: "admin/sessions",
    passwords: "admin/passwords",
    confirmations: "admin/confirmations"
  }

  # Admin routes
  namespace :admin do
    root "dashboard#index"
    get "dashboard", to: "dashboard#index"

    resources :restaurants do
      resources :menu_items, except: [ :show ]
    end

    resources :users, only: [ :index, :show, :edit, :update, :destroy ] do
      member do
        patch :toggle_status
      end
    end

    resources :admin_users, except: [ :show ] do
      member do
        patch :toggle_status
      end
    end

    resources :reservations, only: [ :index, :show, :edit, :update ] do
      member do
        patch :confirm
        patch :cancel
      end
    end

    resources :reviews, only: [ :index, :show, :destroy ]
  end

  # User authentication
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Root route
  root "home#index"

  # User routes
  resources :users, only: [ :show, :edit, :update ] do
    member do
      get :favorites
    end
  end

  # Restaurant routes
  resources :restaurants, only: [ :index, :show ] do
    resources :reservations, except: [ :edit, :update, :destroy ] do
      resources :payments, only: [ :new, :create, :show ] do
        member do
          patch :refund
        end
      end
    end
    resources :reviews, except: [ :edit, :update, :destroy ]
    member do
      post :favorite
      delete :unfavorite
      get :available_times
    end
  end

  # Reservation management
  resources :reservations, only: [ :show, :index ] do
    member do
      patch :cancel
    end
  end

  # Search and filter routes
  get "search", to: "restaurants#index"

  # Payment webhooks
  post "webhooks/midtrans", to: "webhooks#midtrans"
  post "webhooks/dana", to: "webhooks#dana"
  post "webhooks/ovo", to: "webhooks#ovo"
  post "webhooks/gopay", to: "webhooks#gopay"

  # Language switching
  get "set_language/:locale", to: "application#set_language", as: :set_language

  # Static pages
  get "about", to: "pages#about"
  get "contact", to: "pages#contact"
  get "privacy", to: "pages#privacy"
  get "terms", to: "pages#terms"
  get "help", to: "pages#help"

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
end

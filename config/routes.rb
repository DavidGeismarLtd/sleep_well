Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Root - Waitlist landing page
  root "waitlist#index"

  # Waitlist
  resources :waitlist, only: [ :index, :create ]

  # Product page
  get "sleep-upgrade", to: "products#show", as: :product

  # Authentication
  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  get "signup", to: "registrations#new"
  post "signup", to: "registrations#create"

  resource :password, only: [ :new, :create, :edit, :update ]

  # Account
  resource :account, only: [ :show, :edit, :update, :destroy ]

  # Checkout
  get "upgrade", to: "checkout#show"
  post "checkout", to: "checkout#create"
  get "checkout/success", to: "checkout#success", as: :checkout_success

  # Subscriptions
  resources :subscriptions, only: [ :index, :show ] do
    member do
      post :pause
      post :resume
      delete :cancel
    end
  end

  get "billing", to: "subscriptions#billing_portal", as: :billing_portal

  # Webhooks
  post "webhooks/stripe", to: "webhooks#stripe"

  # Admin namespace
  namespace :admin do
    root "dashboard#index"

    resources :orders, only: [ :index, :show, :update ]
    resources :subscriptions, only: [ :index, :show, :update ]
    resources :customers, only: [ :index, :show ]
    resources :waitlist_entries, only: [ :index, :destroy ] do
      collection do
        get :export
      end
    end
  end
end

Rails.application.routes.draw do

  namespace :api do
    namespace :v1 do
      resources :hospitals, only: [:index, :show, :create, :update, :destroy] do
        resources :favorites, only: [:create, :destroy]
      end

      get 'favorites', to: 'favorites#index'

      resources :notifications, only: [:index]

      get "login_user", to: "login_user#index"

      mount_devise_token_auth_for "User", at: "auth", controllers: {
        registrations: "api/v1/auth/registrations"
      }

      namespace :auth do
        resources :sessions, only: [:index]
      end
    end
  end

  if Rails.env.development?
    mount LetterOpenerWeb::Engine, at: "/letter_opener"
  end
end
Rails.application.routes.draw do
  mount ActionCable.server => '/cable'  # これを追加

  namespace :api do
    namespace :v1 do
      resources :hospitals, only: [:index, :show, :create, :update, :destroy] do
        resource :favorites, only: [:index, :create, :destroy]
      end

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
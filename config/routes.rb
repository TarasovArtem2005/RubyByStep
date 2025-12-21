Rails.application.routes.draw do

  root "sessions#new"
  # Аутентификация
  get "/login", to: "sessions#new"
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  # Регистрация
  resources :users, only: [:new, :create]
  get "/register", to: "users#new"

  # Задачи и решения
  resources :tasks, only: [:index, :show] do
    resources :solutions, only: [:create]
  end

  get "up" => "rails/health#show", as: :rails_health_check
end

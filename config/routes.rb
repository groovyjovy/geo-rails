Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    namespace :v1 do
      resources :users, only: %i[index show create update destroy] do
        resources :points, only: %i[index create], module: :users
      end
      resources :points, only: %i[index show update destroy] do
        get "nearby", on: :collection
      end
    end
  end
end

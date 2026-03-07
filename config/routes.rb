# frozen_string_literal: true

require 'sidekiq/web'

Rails.application.routes.draw do
  root 'rails/health#show'

  mount Sidekiq::Web => '/sidekiq'

  resources :products

  get 'up' => 'rails/health#show', as: :rails_health_check

  resource :cart, only: %i[show create] do
    post 'add_item', to: 'carts#add_item'
    delete ':product_id', to: 'carts#remove_item'
  end
end

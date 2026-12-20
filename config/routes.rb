Rails.application.routes.draw do
  get "dashboard", to: "dashboard#index"
   get "categories/:name", to: "categories#show", as: :category
   resources :listings do
  resources :favorites, only: [:create]
  resources :conversations, only: [:create]
end

resources :conversations, only: [:show] do
  resources :messages, only: [:create]
end

resources :favorites, only: [:destroy]
  get "search", to: "listings#search"
  devise_for :users
  
  root "home#index"

  get "home/index"
end
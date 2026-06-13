Rails.application.routes.draw do
  resource :session
  resource :registration, only: [ :new, :create ]

  root "artworks#index"

  resources :artworks, only: [ :index, :show ] do
    resource :favorite, only: [ :create, :destroy ]
    resources :comments, only: [ :create, :destroy ]
  end

  resources :exhibitions, only: [ :index, :show ] do
    resources :submissions, only: [ :create ], controller: "exhibition_submissions"
  end

  namespace :account do
    resource :profile, only: [ :edit, :update ]
    resource :password, only: [ :update ]
    resource :artist, only: [ :show, :new, :edit, :update, :create ]
    resources :artworks
  end

  namespace :admin do
    root "dashboard#show"
    resources :artists
    resources :artworks
    resources :exhibitions
    resources :exhibition_submissions, only: [ :index ] do
      member do
        patch :approve
        patch :reject
      end
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check
end

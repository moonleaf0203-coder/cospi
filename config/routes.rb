Rails.application.routes.draw do
  devise_for :users
 
  root 'tweets#top'
  get "tweets/top" => "tweets#top", as: :tweets_top
   
  resources :users, only: [:show]

  resources :tweets do
    resources :likes, only: [:create, :destroy]
  end
end

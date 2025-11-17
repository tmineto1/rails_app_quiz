Rails.application.routes.draw do

  get "up" => "rails/health#show", as: :rails_health_check

  post '/jobs', to: 'jobs#create'

  get '/jobs/:id', to: 'jobs#show'
  
  get '/jobs', to: 'jobs#index'



end

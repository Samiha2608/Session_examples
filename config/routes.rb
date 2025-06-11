Rails.application.routes.draw do
  namespace :api do
    resources :users, only: [ :index, :show ]
end
  get "debug_test/inspect"
  get "literals/index"
  get "examples/show"
  root "users#new"        # The root path shows the login form for this example

  get "login", to: "users#new"     # Route for displaying the login form
  post "login", to: "users#create" # Route for processing the login form
  delete "logout", to: "users#destroy" # Route for logging out the user
  # format checking
  get "example", to: "examples#show"
  # for literals checking
  get "literals", to: "literals#index"
  # byebug usage
  get "/debug", to: "debug_test#inspect"
end

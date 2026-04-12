Rails.application.routes.draw do
  namespace :api do
    resources :players
    resources :tournament_results, only: [ :index, :create ]
    get "/leaderboard", to: "leaderboard#index"
  end
end

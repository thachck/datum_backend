Rails.application.routes.draw do
  post "/graphql", to: "graphql#execute", constraints: {format: "json"}
  get "up" => "rails/health#show", :as => :rails_health_check
end
